<!-- #include file="Includes/begin.asp" -->
<style>
	/* ---------- Lumbleau audio player ---------- */
	.lap{box-sizing:border-box;max-width:620px;margin:0 0 10px;padding:20px 22px;background:#fff;border:1px solid #e3ddd3;border-radius:16px;font-family:Arial,Helvetica,sans-serif;color:#1f2d3d;text-align:left;}
	.lap *{box-sizing:border-box;}
	.lap,.lap div,.lap span,.lap h3,.lap input{float:none!important;position:static!important;clear:none!important;max-width:none;}
	.lap div{width:auto!important;}
	.lap{display:block!important;clear:both!important;width:100%!important;max-width:620px!important;height:auto!important;}
	.lap-backrow{display:block!important;float:none!important;clear:both!important;width:100%!important;margin:0 0 16px!important;padding:0!important;text-align:left!important;}
	.lap-backrow button{float:none!important;position:static!important;}
	.lap .lap-top{display:flex!important;flex-direction:row!important;gap:16px;align-items:center;width:100%!important;}
	.lap .lap-info{display:block!important;flex:1 1 auto!important;min-width:0;width:auto!important;}
	.lap .lap-art{flex:0 0 96px!important;width:96px!important;height:96px!important;border-radius:12px;background:#253c5c;color:#f6e7c8;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:4px;}
	.lap-art svg{width:32px;height:32px;}
	.lap-eq{display:flex;gap:3px;align-items:flex-end;height:18px;}
	.lap-eq i{display:block;width:4px;height:4px;background:#f0a08a;border-radius:2px;}
	.lap.playing .lap-eq i{animation:lapEq 1s ease-in-out infinite;}
	.lap.playing .lap-eq i:nth-child(2){animation-delay:.2s;}
	.lap.playing .lap-eq i:nth-child(3){animation-delay:.4s;}
	.lap.playing .lap-eq i:nth-child(4){animation-delay:.6s;}
	@keyframes lapEq{0%,100%{height:4px;}50%{height:18px;}}
	.lap-lbl{font-size:11px;font-weight:bold;letter-spacing:1px;color:#c0583f;text-transform:uppercase;}
	.lap-ttl{margin:4px 0 2px!important;padding:0!important;font-family:Arial,Helvetica,sans-serif!important;font-size:20px!important;font-weight:bold;line-height:1.25;color:#1f2d3d;}
	.lap-sub{font-size:13px;color:#5b6b7c;}
	.lap-seek{display:block!important;width:100%!important;height:6px!important;margin:22px 0 6px!important;padding:0!important;border:none!important;border-radius:3px;background:linear-gradient(to right,#ea6d4e var(--p,0%),#efe9df var(--p,0%))!important;-webkit-appearance:none;appearance:none;cursor:pointer;outline-offset:4px;}
	.lap-seek::-webkit-slider-thumb{-webkit-appearance:none;width:16px;height:16px;border-radius:50%;background:#ea6d4e;border:2px solid #fff;box-shadow:0 0 0 1px #ea6d4e;}
	.lap-seek::-moz-range-thumb{width:14px;height:14px;border-radius:50%;background:#ea6d4e;border:2px solid #fff;box-shadow:0 0 0 1px #ea6d4e;}
	.lap .lap-times{display:flex!important;width:100%!important;justify-content:space-between;font-size:12px;color:#5b6b7c;}
	.lap .lap-ctr{display:flex!important;width:100%!important;align-items:center;justify-content:center;gap:22px;margin:12px 0 14px;}
	.lap button{font-family:Arial,Helvetica,sans-serif;margin:0!important;min-width:0!important;width:auto;text-transform:none!important;line-height:normal;cursor:pointer;}
	.lap .lap-skip{width:48px!important;height:48px!important;padding:0!important;border-radius:50%!important;border:1px solid #e3ddd3!important;background:#faf6ee!important;color:#253c5c!important;display:flex;flex-direction:column;align-items:center;justify-content:center;font-size:10px;font-weight:bold;}
	.lap .lap-skip:hover{background:#f3ecdf!important;}
	.lap .lap-skip svg{width:18px;height:18px;}
	.lap .lap-play{width:66px!important;height:66px!important;padding:0!important;border:none!important;border-radius:50%!important;background:#ea6d4e!important;color:#fff!important;display:flex;align-items:center;justify-content:center;}
	.lap .lap-play:hover{background:#d85c3e!important;}
	.lap .lap-play svg{width:30px;height:30px;}
	.lap .lap-play .lap-i-pause{display:none;}
	.lap.playing .lap-play .lap-i-pause{display:block;}
	.lap.playing .lap-play .lap-i-play{display:none;}
	.lap .lap-bot{display:flex!important;width:100%!important;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap;padding-top:12px;border-top:1px solid #f1ece4;}
	.lap .lap-spd{padding:6px 14px!important;border:1px solid #9fd0db!important;border-radius:999px!important;background:#dbeff3!important;color:#1a5a68!important;font-size:13px;font-weight:bold;}
	.lap .lap-spd:hover{background:#c6e6ed!important;}
	.lap .lap-vol{display:flex!important;align-items:center;gap:8px;color:#253c5c;}
	.lap-vol svg{flex:0 0 20px;width:20px;height:20px;}
	.lap-vol input{width:120px!important;margin:0!important;accent-color:#ea6d4e;}
	.lap-resume{display:none;margin-top:12px;padding:8px 12px;font-size:13px;background:#fdf6e9;border:1px solid #f0d9a8;border-radius:8px;color:#633806;}
	.lap-resume a{color:#c0583f;font-weight:bold;text-decoration:underline;cursor:pointer;}
	.lap-err{display:none;margin-top:12px;padding:8px 12px;font-size:13px;background:#fbe4dc;border:1px solid #efb4a3;border-radius:8px;color:#8f3b27;}
	.lap-keys{margin-top:10px;font-size:11px;color:#888780;text-align:center;}
	@media (max-width:600px){
		.lap{padding:16px 14px!important;border-radius:12px;}
		.lap .lap-top{gap:12px;}
		.lap .lap-art{flex-basis:64px!important;width:64px!important;height:64px!important;border-radius:10px;}
		.lap-art svg{width:24px;height:24px;}
		.lap-eq{height:12px;}
		.lap-ttl{font-size:17px!important;}
		.lap-sub{font-size:12px;}
		.lap-seek{margin-top:18px!important;}
		.lap .lap-ctr{gap:18px;margin:10px 0 12px;}
		.lap .lap-play{width:60px!important;height:60px!important;}
		.lap .lap-skip{width:44px!important;height:44px!important;}
		.lap .lap-bot{flex-direction:column!important;align-items:stretch!important;gap:10px;}
		.lap .lap-spd{align-self:flex-start;}
		.lap-vol input{flex:1 1 auto!important;width:auto!important;}
		.lap-keys{display:none!important;}
	}
</style>
<script>
	document.addEventListener('DOMContentLoaded', function () {
		var root = document.getElementById('lap');
		if (!root) return;
		var audio = document.getElementById('lap-audio');
		var seek = root.querySelector('.lap-seek');
		var cur = root.querySelector('.lap-cur');
		var rem = root.querySelector('.lap-rem');
		var spdBtn = root.querySelector('.lap-spd');
		var vol = root.querySelector('.lap-vol input');
		var resume = root.querySelector('.lap-resume');
		var speeds = [1, 1.25, 1.5, 1.75, 2, 0.75];
		var speedIndex = 0;
		var seeking = false;
		var key = 'lumbleauAudio:' + audio.querySelector('source').getAttribute('src');

		// Custom controls replace the browser's default player
		audio.removeAttribute('controls');
		root.style.display = '';

		// Saved in the browser's storage, with a cookie as a backup (kept for 1 year)
		function cookieName(name) { return 'lap_' + name.replace(/[^A-Za-z0-9]/g, '_').slice(-120); }
		function store(name, value) {
			try { localStorage.setItem(name, value); } catch (e) {}
			try { document.cookie = cookieName(name) + '=' + encodeURIComponent(value) + ';max-age=31536000;path=/;SameSite=Lax'; } catch (e) {}
		}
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
		function render() {
			var d = audio.duration || 0;
			var t = audio.currentTime || 0;
			if (!seeking) seek.value = d ? (t / d * 1000) : 0;
			seek.style.setProperty('--p', (seek.value / 10) + '%');
			cur.textContent = fmt(seeking && d ? seek.value / 1000 * d : t);
			rem.textContent = '-' + fmt(d - (seeking && d ? seek.value / 1000 * d : t));
		}
		function toggle() { if (audio.paused) { audio.play(); } else { audio.pause(); } }
		function skip(sec) { audio.currentTime = Math.min(Math.max(0, audio.currentTime + sec), audio.duration || 0); render(); }

		root.querySelector('.lap-play').addEventListener('click', toggle);
		root.querySelector('.lap-back').addEventListener('click', function () { skip(-15); });
		root.querySelector('.lap-fwd').addEventListener('click', function () { skip(15); });

		seek.addEventListener('input', function () { seeking = true; render(); });
		seek.addEventListener('change', function () {
			if (audio.duration) audio.currentTime = seek.value / 1000 * audio.duration;
			seeking = false; render();
		});

		spdBtn.addEventListener('click', function () {
			speedIndex = (speedIndex + 1) % speeds.length;
			audio.playbackRate = speeds[speedIndex];
			spdBtn.textContent = 'Speed ' + speeds[speedIndex] + 'x';
			store('lumbleauAudioSpeed', speedIndex);
		});

		vol.addEventListener('input', function () {
			audio.volume = vol.value / 100;
			store('lumbleauAudioVolume', vol.value);
		});

		audio.addEventListener('play', function () { root.classList.add('playing'); root.querySelector('.lap-play').setAttribute('aria-label', 'Pause'); });
		audio.addEventListener('pause', function () { root.classList.remove('playing'); root.querySelector('.lap-play').setAttribute('aria-label', 'Play'); store(key, audio.currentTime); });
		audio.addEventListener('timeupdate', function () {
			render();
			if (Math.floor(audio.currentTime) % 5 === 0) store(key, audio.currentTime);
		});
		audio.addEventListener('ended', function () { store(key, 0); });
		// Save the exact spot when the student leaves or closes the page
		window.addEventListener('pagehide', function () { if (audio.currentTime > 0) store(key, audio.currentTime); });
		audio.addEventListener('error', function () { root.querySelector('.lap-err').style.display = 'block'; }, true);
		audio.querySelector('source').addEventListener('error', function () { root.querySelector('.lap-err').style.display = 'block'; });

		audio.addEventListener('loadedmetadata', function () {
			var saved = parseFloat(load(key));
			if (saved > 10 && saved < audio.duration - 10) {
				audio.currentTime = saved;
				resume.querySelector('.lap-at').textContent = fmt(saved);
				resume.style.display = 'block';
			}
			render();
		});
		resume.querySelector('a').addEventListener('click', function (e) {
			e.preventDefault();
			audio.currentTime = 0; store(key, 0); resume.style.display = 'none'; render();
		});

		// Keyboard: Space = play/pause, Left/Right = skip 15 seconds
		document.addEventListener('keydown', function (e) {
			var tag = (e.target.tagName || '').toLowerCase();
			if (tag === 'input' || tag === 'textarea' || tag === 'select' || e.target.isContentEditable) return;
			if (e.code === 'Space' || e.key === ' ') { e.preventDefault(); toggle(); }
			else if (e.key === 'ArrowLeft') { skip(-15); }
			else if (e.key === 'ArrowRight') { skip(15); }
		});

		// Restore the student's last speed and volume
		var sv = parseInt(load('lumbleauAudioSpeed'), 10);
		if (sv > 0 && sv < speeds.length) { speedIndex = sv; audio.playbackRate = speeds[sv]; spdBtn.textContent = 'Speed ' + speeds[sv] + 'x'; }
		var vv = load('lumbleauAudioVolume');
		vol.value = vv !== null ? vv : 50;
		audio.volume = vol.value / 100;

		render();
		var p = audio.play();
		if (p && p.catch) p.catch(function () {});  // browser may block autoplay; student presses Play
	});
</script>

<%
Function LapIcon(strName)
	Dim strStart
	strStart = "<svg viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'"
	Select Case strName
		Case "headphones"
			LapIcon = strStart & "><path d='M4 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/><path d='M15 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/><path d='M4 15v-3a8 8 0 0 1 16 0v3'/></svg>"
		Case "play"
			LapIcon = strStart & " class='lap-i-play'><path d='M7 4v16l13 -8z' fill='currentColor'/></svg>"
		Case "pause"
			LapIcon = strStart & " class='lap-i-pause'><path d='M6 5h4v14h-4z' fill='currentColor'/><path d='M14 5h4v14h-4z' fill='currentColor'/></svg>"
		Case "back"
			LapIcon = strStart & "><path d='M9 4.55a8 8 0 0 1 6 14.9m0 -4.45v5h5'/><path d='M5.63 7.16l0 .01'/><path d='M4.06 11l0 .01'/><path d='M4.63 15.1l0 .01'/><path d='M7.16 18.37l0 .01'/><path d='M11 19.94l0 .01'/></svg>"
		Case "fwd"
			LapIcon = strStart & "><path d='M15 4.55a8 8 0 0 0 -6 14.9m0 -4.45v5h-5'/><path d='M18.37 7.16l0 .01'/><path d='M13 4.06l0 .01'/><path d='M19.94 11l0 .01'/><path d='M19.37 15.1l0 .01'/><path d='M16.84 18.37l0 .01'/></svg>"
		Case "volume"
			LapIcon = strStart & "><path d='M15 8a5 5 0 0 1 0 8'/><path d='M17.7 5a9 9 0 0 1 0 14'/><path d='M6 15h-2a1 1 0 0 1 -1 -1v-4a1 1 0 0 1 1 -1h2l3.5 -4.5a.8 .8 0 0 1 1.5 .5v14a.8 .8 0 0 1 -1.5 .5l-3.5 -4.5'/></svg>"
	End Select
End Function

Sub Main (objConnection)

	strTemplate = "\public\main.tpl"
	strHeader = "Audio Materials"
	strCourse = Request.QueryString("Course")
	strMP3 = Request.QueryString("MP3")

	If InStr(strCourse, "College") > 0 Then

		strCourse = Replace(Request.QueryString("Course"), "College ", "")

		'strCourse = "Real Estate Economics" & " " & Replace(Replace(Replace(strMP3, "Economics_", ""), "_", " "), ".mp3", "")
		strCourse = Replace(Replace(strMP3, strCourse & " _", ""), "_", " ")
        'strMP3 = "https://" & Request.ServerVariables("SERVER_NAME") & "/slideshow/CollegeCoursesAudio/" & strMP3
        strMP3 = g_strPublicURL & "/slideshow/CollegeCoursesAudio/" & strMP3
    Else
        'strMP3 = "https://" & Request.ServerVariables("SERVER_NAME") & "/slideshow/CEAudio/" & strMP3
        strMP3 = g_strPublicURL & "/slideshow/CEAudio/" & strMP3
    End If

	'---------- Title and subtitle for the player ----------
	'College:  Course=College Practice, MP3=Practice_Chapter_1.mp3  ->  "Chapter 1" / "Real Estate Practice"
	'CE:       Course=(blank),          MP3=CE.1.Agency.mp3          ->  "Agency"    / "Continuing Education"
	strFile = Trim(Replace(Request.QueryString("MP3"), ".mp3", ""))
	strCourseParam = Request.QueryString("Course")

	If InStr(strCourseParam, "College") > 0 Then
		strSubject = Trim(Replace(strCourseParam, "College ", ""))
		If strSubject = "Mortgage" Or strSubject = "Mortgage Loan Brokering" Then
			strSubject = "Mortgage Loan Brokering"
		Else
			strSubject = "Real Estate " & strSubject
		End If
		intPos = InStr(strFile, "_")
		If intPos > 0 Then
			strTitle = Replace(Mid(strFile, intPos + 1), "_", " ")
		Else
			strTitle = Replace(strFile, "_", " ")
		End If
		strSub = strSubject
	Else
		strTitle = strFile
		If Left(strTitle, 3) = "CE." Then
			intPos = InStr(4, strTitle, ".")
			If intPos > 0 Then strTitle = Mid(strTitle, intPos + 1)
		End If
		strSub = "Continuing Education"
	End If

	strTitle = Trim(strTitle)
	If strTitle = "" Then strTitle = "Audio Lesson"

	'---------- Player markup ----------
	strPlayer = "<div class='lap' id='lap' style='display:none'>"
	strPlayer = strPlayer & "<div class='lap-top'>"
	strPlayer = strPlayer & "<div class='lap-art'>" & LapIcon("headphones") & "<div class='lap-eq'><i></i><i></i><i></i><i></i></div></div>"
	strPlayer = strPlayer & "<div class='lap-info'><div class='lap-lbl'>Now playing</div>"
	strPlayer = strPlayer & "<h3 class='lap-ttl'>" & Server.HTMLEncode(strTitle) & "</h3>"
	strPlayer = strPlayer & "<div class='lap-sub'>" & Server.HTMLEncode(strSub) & " &middot; Lumbleau Real Estate School</div></div>"
	strPlayer = strPlayer & "</div>"
	strPlayer = strPlayer & "<input class='lap-seek' type='range' min='0' max='1000' step='1' value='0' aria-label='Seek'>"
	strPlayer = strPlayer & "<div class='lap-times'><span class='lap-cur'>0:00</span><span class='lap-rem'>-0:00</span></div>"
	strPlayer = strPlayer & "<div class='lap-ctr'>"
	strPlayer = strPlayer & "<button type='button' class='lap-skip lap-back' aria-label='Back 15 seconds'>" & LapIcon("back") & "15</button>"
	strPlayer = strPlayer & "<button type='button' class='lap-play' aria-label='Play'>" & LapIcon("play") & LapIcon("pause") & "</button>"
	strPlayer = strPlayer & "<button type='button' class='lap-skip lap-fwd' aria-label='Forward 15 seconds'>" & LapIcon("fwd") & "15</button>"
	strPlayer = strPlayer & "</div>"
	strPlayer = strPlayer & "<div class='lap-bot'>"
	strPlayer = strPlayer & "<button type='button' class='lap-spd' aria-label='Playback speed'>Speed 1x</button>"
	strPlayer = strPlayer & "<div class='lap-vol'>" & LapIcon("volume") & "<input type='range' min='0' max='100' step='1' value='50' aria-label='Volume'></div>"
	strPlayer = strPlayer & "</div>"
	strPlayer = strPlayer & "<div class='lap-resume'>Picked up where you left off at <span class='lap-at'></span> &middot; <a href='#'>Start over</a></div>"
	strPlayer = strPlayer & "<div class='lap-err'>This audio file couldn&#39;t be loaded. Please try again later or call 877-635-9944.</div>"
	strPlayer = strPlayer & "<div class='lap-keys'>Keyboard: Space to play/pause &middot; &larr; &rarr; to skip 15 seconds</div>"
	strPlayer = strPlayer & "</div>"

	'Browser's built-in player is the fallback if the custom player can't run
	strPlayer = strPlayer & "<audio id='lap-audio' preload='metadata' controls>" & _
		"<source type='audio/mpeg' src='" & Server.HTMLEncode(strMP3) & "'>" & _
		"Sorry, your browser does not support HTML5 audio." & _
	"</audio>"

	strBodyContent = _
		"<section class=""KentTestContainerBody"">" & _
			"<div>" & _
				"<p class=""KentText"">" & strHeader & "</p>" & _
			"</div>" & _
		"</section>" & _

		"<section class=""collegeCoursesMainBody"">" & _
			"<article class=""textbooksBlock"">" & _
				"<div class=""textbooksBlockRight"">" & _
					"<div class=""lap-backrow""><button type=""button"" onclick=""history.back();"" onmouseover=""this.style.backgroundColor='#d85c3e';"" onmouseout=""this.style.backgroundColor='#ea6d4e';"" style=""display:inline-block;background-color:#ea6d4e;color:#ffffff;border:none;border-radius:50px;padding:8px 20px;margin:0px;min-width:0;max-width:none;width:auto;font-family:Arial,sans-serif;font-size:14px;font-weight:bold;text-transform:none;line-height:normal;cursor:pointer;"">&laquo; Back</button></div>" & _
					strPlayer & _
				"</div>" & _
			"</article>" & _
		"</section>"

	CreatePublicPage objConnection, strTemplate, strBodyContent, strHeader
	objConnection.Close

End Sub

Global "Main (objConnection)", false

%>

<!-- #include file="Includes/end.asp" -->
