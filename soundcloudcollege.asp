<!-- #include file="Includes/begin.asp" -->
<style>
	/* ---------- Lumbleau audio chapter list ---------- */
	.lal,.lal div,.lal span,.lal a,.lal h2{float:none!important;position:static!important;clear:none!important;box-sizing:border-box;}
	.lal{display:block!important;clear:both!important;width:100%!important;max-width:720px!important;margin:0 0 16px!important;padding:0!important;font-family:Arial,Helvetica,sans-serif;color:#1f2d3d;text-align:left;}
	.lal div{width:auto!important;}
	.lal-backrow{display:block!important;float:none!important;clear:both!important;width:100%!important;margin:0 0 16px!important;padding:0!important;text-align:left!important;}
	.lal-backrow button{float:none!important;position:static!important;}
	.lal .lal-head{display:flex!important;align-items:center;gap:16px;padding:18px 20px!important;background:#fff;border:1px solid #e3ddd3;border-radius:16px 16px 0 0;border-bottom:none;}
	.lal .lal-art{flex:0 0 72px!important;width:72px!important;height:72px!important;border-radius:12px;background:#253c5c;color:#f6e7c8;display:flex!important;align-items:center;justify-content:center;}
	.lal-art svg{width:30px;height:30px;}
	.lal .lal-info{flex:1 1 auto!important;min-width:0;}
	.lal-lbl{font-size:11px;font-weight:bold;letter-spacing:1px;color:#c0583f;text-transform:uppercase;}
	.lal h2.lal-ttl{margin:4px 0 2px!important;padding:0!important;border:none!important;font-family:Arial,Helvetica,sans-serif!important;font-size:22px!important;font-weight:bold;line-height:1.25;color:#1f2d3d;text-transform:none!important;}
	.lal-sub{font-size:13px;color:#5b6b7c;}
	.lal .lal-list{display:block!important;margin:0!important;padding:0!important;background:#fff;border:1px solid #e3ddd3;border-radius:0 0 16px 16px;overflow:hidden;}
	.lal a.lal-row{display:flex!important;align-items:center;gap:14px;width:100%!important;padding:12px 20px!important;margin:0!important;border-top:1px solid #f1ece4;color:#1f2d3d!important;text-decoration:none!important;background:#fff;}
	.lal a.lal-row:hover,.lal a.lal-row:focus{background:#faf6ee;}
	.lal .lal-num{flex:0 0 36px!important;width:36px!important;height:36px!important;border-radius:50%;background:#faf6ee;border:1px solid #e3ddd3;color:#253c5c;display:flex!important;align-items:center;justify-content:center;font-size:14px;font-weight:bold;}
	.lal .lal-row.gloss .lal-num{background:#dbeff3;border-color:#9fd0db;color:#1a5a68;}
	.lal .lal-text{flex:1 1 auto!important;min-width:0;}
	.lal-name{display:block!important;font-size:15px;font-weight:bold;}
	.lal-desc{display:block!important;font-size:12px;color:#5b6b7c;margin-top:2px;}
	.lal-resume{display:none!important;flex:0 0 auto;padding:3px 10px;border-radius:999px;border:1px solid #f0d9a8;background:#fdf6e9;color:#633806;font-size:12px;font-weight:bold;white-space:nowrap;}
	.lal-row.inprog .lal-resume{display:inline-block!important;}
	.lal .lal-go{flex:0 0 36px!important;width:36px!important;height:36px!important;border-radius:50%;background:#ea6d4e;color:#fff;display:flex!important;align-items:center;justify-content:center;}
	.lal a.lal-row:hover .lal-go{background:#d85c3e;}
	.lal-go svg{width:16px;height:16px;margin-left:2px;}
	@media (max-width:600px){
		.lal .lal-head{padding:14px!important;gap:12px;}
		.lal .lal-art{flex-basis:56px!important;width:56px!important;height:56px!important;}
		.lal-art svg{width:24px;height:24px;}
		.lal h2.lal-ttl{font-size:18px!important;}
		.lal a.lal-row{padding:10px 14px!important;gap:10px;}
		.lal .lal-num{flex-basis:32px!important;width:32px!important;height:32px!important;font-size:13px;}
		.lal .lal-go{flex-basis:32px!important;width:32px!important;height:32px!important;}
		.lal-desc{display:none!important;}
	}
</style>
<script>
	// Show "Resume 12:34" on chapters the student has started (same saved spot the player uses)
	document.addEventListener('DOMContentLoaded', function () {
		function cookieName(name) { return 'lap_' + name.replace(/[^A-Za-z0-9]/g, '_').slice(-120); }
		function load(name) {
			var v = null;
			try { v = localStorage.getItem(name); } catch (e) {}
			if (v === null) {
				try {
					var m = document.cookie.match(new RegExp('(?:^|; )' + cookieName(name) + '=([^;]*)'));
					if (m) v = decodeURIComponent(m[1]);
				} catch (e) {}
			}
			return v;
		}
		function fmt(s) {
			s = Math.max(0, Math.round(s || 0));
			var h = Math.floor(s / 3600), m = Math.floor(s % 3600 / 60), x = s % 60;
			return (h ? h + ':' + (m < 10 ? '0' : '') + m : m) + ':' + (x < 10 ? '0' : '') + x;
		}
		var rows = document.querySelectorAll('.lal-row[data-src]');
		for (var i = 0; i < rows.length; i++) {
			var t = parseFloat(load('lumbleauAudio:' + rows[i].getAttribute('data-src')));
			if (t > 10) {
				rows[i].className += ' inprog';
				rows[i].querySelector('.lal-resume').textContent = 'Resume ' + fmt(t);
			}
		}
	});
</script>

<%
Function LalRow(strCourse, strHeader, strChapter, strName, strNum, strExtraClass)
	Dim strFile, strSrc, strIconPlay
	strIconPlay = "<svg viewBox='0 0 24 24' aria-hidden='true'><path d='M7 4v16l13 -8z' fill='currentColor'/></svg>"

	'Same file name SoundCloudXref.asp builds, so the saved spot can be shown here
	If strChapter = "0" Then
		strFile = Replace(strCourse, "College ", "") & "_Glossary.mp3"
	Else
		strFile = Replace(strCourse, "College ", "") & "_Chapter_" & strChapter & ".mp3"
	End If
	strSrc = g_strPublicURL & "/slideshow/CollegeCoursesAudio/" & strFile

	LalRow = "<a class='lal-row" & strExtraClass & "' href='SoundCloudXref.asp?Course=" & Server.URLEncode(strCourse) & "&amp;Chapter=" & strChapter & "' data-src='" & Server.HTMLEncode(strSrc) & "'>" & _
		"<span class='lal-num'>" & strNum & "</span>" & _
		"<span class='lal-text'><span class='lal-name'>" & strName & "</span><span class='lal-desc'>" & Server.HTMLEncode(strHeader) & "</span></span>" & _
		"<span class='lal-resume'></span>" & _
		"<span class='lal-go'>" & strIconPlay & "</span>" & _
	"</a>"
End Function

Sub Main (objConnection)

	strTemplate = "\public\main.tpl"
	strCourse = Request.QueryString("Course")

    If strCourse = "College Mortgage Loan Brokering" Then
        strHeader = Replace(strCourse, "College ", "")
        strCourse = "College Mortgage"
    Else
        strHeader = "Real Estate " & Replace(strCourse, "College ", "")
    End If

	strIconHeadphones = "<svg viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'>" & _
		"<path d='M4 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/>" & _
		"<path d='M15 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/>" & _
		"<path d='M4 15v-3a8 8 0 0 1 16 0v3'/></svg>"

	'---------- Chapter list ----------
	strList = "<div class='lal'>"
	strList = strList & "<div class='lal-head'>"
	strList = strList & "<div class='lal-art'>" & strIconHeadphones & "</div>"
	strList = strList & "<div class='lal-info'><div class='lal-lbl'>Audio lessons</div>"
	strList = strList & "<h2 class='lal-ttl'>" & Server.HTMLEncode(strHeader) & "</h2>"
	strList = strList & "<div class='lal-sub'>Glossary and 15 chapters &middot; Pick a chapter to listen</div></div>"
	strList = strList & "</div>"
	strList = strList & "<div class='lal-list'>"
	strList = strList & LalRow(strCourse, strHeader, "0", "Glossary", "G", " gloss")
	For intChapter = 1 To 15
		strList = strList & LalRow(strCourse, strHeader, CStr(intChapter), "Chapter " & intChapter, CStr(intChapter), "")
	Next
	strList = strList & "</div>"
	strList = strList & "</div>"

	strBodyContent = _
		"<section class=""KentTestContainerBody"">" & _
			"<div>" & _
				"<p class=""KentText"">" & strHeader & "</p>" & _
			"</div>" & _
		"</section>" & _

		"<section class=""collegeCoursesMainBody"">" & _
			"<article class=""textbooksBlock"">" & _
				"<div class=""textbooksBlockRight"">" & _
					"<div class=""lal-backrow""><button type=""button"" onclick=""history.back();"" onmouseover=""this.style.backgroundColor='#d85c3e';"" onmouseout=""this.style.backgroundColor='#ea6d4e';"" style=""display:inline-block;background-color:#ea6d4e;color:#ffffff;border:none;border-radius:50px;padding:8px 20px;margin:0px;min-width:0;max-width:none;width:auto;font-family:Arial,sans-serif;font-size:14px;font-weight:bold;text-transform:none;line-height:normal;cursor:pointer;"">&laquo; Back</button></div>" & _
					strList & _
				"</div>" & _
			"</article>" & _
		"</section>"

	CreatePublicPage objConnection, strTemplate, strBodyContent, strHeader
	objConnection.Close

End Sub

Global "Main (objConnection)", false

%>

<!-- #include file="Includes/end.asp" -->
