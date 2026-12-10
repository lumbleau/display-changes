<!-- #include file="Includes/begin.asp" -->

<%
Sub Main (objConnection)
	
	strCourse = Request.QueryString("Course")

	If InStr(strCourse, "College") > 0 Then
		'College Courses
		strChapter = Request.QueryString("Chapter")

		If strChapter = "0" Then
			strToken = Replace(strCourse, "College ", "") & "_Glossary.mp3"
		Else
			strToken = Replace(strCourse, "College ", "") & "_Chapter_" & strChapter & ".mp3"
		End If

	Else
        'Continuing Education
		Select Case strCourse
			Case "Agency"
				strToken = "CE.1.Agency.mp3"
			Case "Ethics"
				strToken = "CE.2.Ethics.mp3"
			Case "Fair Housing"
				strToken = "CE.3.Fair Housing.mp3"
			Case "Management and Supervision"
				strToken = "CE.4.Management and Supervision.mp3"
			Case "Risk Management"
				strToken = "CE.5.Risk Management.mp3"
			Case "Trust Fund Handling"
				strToken = "CE.6.Trust Fund Handling.mp3"
			Case "Economics and Real Estate"
				strToken = "CE.7.Economics.mp3"
			Case "Real Estate Contracts"
				strToken = "CE.8.Contracts.mp3"
			Case "Implicit Bias"
				strToken = "CE.9.Implicit Bias.mp3"
		End Select

	End If

	If InStr(strCourse, "College") = 0 Then
		strCourse = ""
	End If

	'Encode the values so file names with spaces (e.g. "CE.3.Fair Housing.mp3") pass through cleanly
	Response.Redirect("SoundCloud.asp?Course=" & Server.URLEncode(strCourse) & "&MP3=" & Server.URLEncode(strToken))

	CreatePublicPage objConnection, strTemplate, strBodyContent, strHeader
	objConnection.Close
		
End Sub

Global "Main (objConnection)", false

%>

<!-- #include file="Includes/end.asp" -->
