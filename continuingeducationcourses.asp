<!-- #include file="Includes/begin.asp" -->
<!-- #include file="VNLibs/recordview.asp" -->

<%
	'------------------------------------------------------------
	' Button helpers (Textbook, Audio, Final Exam) - rest of page stays text
	'------------------------------------------------------------
	Function CEStyles()
		CEStyles = _
		"<style>" & _
		".ce-btn,a.ce-btn,a.ce-btn:visited{display:inline-block!important;float:none!important;position:static!important;width:auto!important;height:auto!important;margin:2px 0!important;padding:6px 12px!important;border:1px solid #a9d3b8;border-radius:6px;font-family:Arial,Helvetica,sans-serif;font-size:13px;font-weight:bold;line-height:1.4;text-decoration:none!important;color:#1e5135;background:#dcefe3;}" & _
		"a.ce-btn:hover{background:#c9e6d4;color:#1e5135;}" & _
		".ce-btn.mat,a.ce-btn.mat,a.ce-btn.mat:visited{border-color:#9fd0db;color:#1a5a68;background:#dbeff3;}" & _
		"a.ce-btn.mat:hover{background:#c6e6ed;color:#1a5a68;}" & _
		".ce-btn.disabled{border-color:#efb4a3;color:#8f3b27;background:#fbe4dc;cursor:not-allowed;}" & _
		".ce-btn svg{display:inline-block!important;width:16px;height:16px;margin:0 6px 0 0;vertical-align:-3px;}" & _
		".ce-table{border-collapse:collapse!important;border:none!important;}" & _
		".ce-table td{border:none!important;padding:8px 10px!important;}" & _
		".ce-table tr.ce-head td{border-bottom:2px solid #b9ae9a!important;}" & _
		".ce-table tr.ce-start td{border-top:2px solid #b9ae9a!important;}" & _
		".ce-table .ce-title{display:inline!important;margin:0!important;padding:0!important;font-size:18px!important;font-weight:bold!important;line-height:1.3;}" & _
		"@media (max-width:640px){" & _
			".ce-table,.ce-table tbody{display:block!important;width:100%!important;}" & _
			".ce-table tr.ce-head{display:none!important;}" & _
			".ce-table td.ce-x,.ce-table tbody.ce-group td.ce-x{display:none!important;}" & _
			".ce-table tbody.ce-group{display:grid!important;grid-template-columns:max-content 1fr;justify-items:start;align-items:center;gap:8px 12px;margin-top:6px;padding:12px 0 10px;border-top:2px solid #b9ae9a;}" & _
			".ce-table tbody.ce-group tr{display:contents!important;}" & _
			".ce-table tbody.ce-group td{display:block!important;width:auto!important;padding:0!important;border:none!important;order:3;}" & _
			".ce-table tbody.ce-group td:nth-child(1){order:1;grid-column:1 / -1;}" & _
			".ce-table tbody.ce-group td:nth-child(2){order:2;grid-column:1 / -1;}" & _
			".ce-table tbody.ce-group td:nth-child(3){grid-column:1;}" & _
			".ce-table tbody.ce-group td:nth-child(4),.ce-table tbody.ce-group td:nth-child(5){grid-column:2;}" & _
			".ce-table tbody.ce-group td:nth-child(5):has(.disabled){grid-column:1 / -1;}" & _
			".ce-btn,a.ce-btn{max-width:100%;white-space:normal;}" & _
		"}" & _
		"</style>"
	End Function

	Function CEAttr(strValue)
		CEAttr = Replace(Replace(strValue, "&", "&amp;"), "'", "&#39;")
	End Function

	Function CEStatus(strStatus)
		'Disabled status shows as a salmon button; anything else stays plain text
		If InStr(strStatus, "Disabled") > 0 Then
			CEStatus = "<span class='ce-btn disabled'>" & strStatus & "</span>"
		Else
			CEStatus = strStatus
		End If
	End Function

	Function CEIcon(strType)
		If strType = "pdf" Then
			CEIcon = "<svg viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'>" & _
				"<path d='M14 3v4a1 1 0 0 0 1 1h4'/><path d='M5 12v-7a2 2 0 0 1 2 -2h7l5 5v4'/>" & _
				"<path d='M5 18h1.5a1.5 1.5 0 0 0 0 -3h-1.5v6'/><path d='M17 18h2'/><path d='M20 15h-3v6'/>" & _
				"<path d='M11 15v6h1a2 2 0 0 0 2 -2v-2a2 2 0 0 0 -2 -2h-1z'/></svg>"
		Else
			CEIcon = "<svg viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'>" & _
				"<path d='M4 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/>" & _
				"<path d='M15 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/>" & _
				"<path d='M4 15v-3a8 8 0 0 1 16 0v3'/></svg>"
		End If
	End Function

	Function GetAllAssessments(objConnection, strUserID, strClassID)
		'RETRIEVE ASSESSMENTS FOR EACH CE CLASS
		
		Response.Cookies("UserID") = Session("UserID")

		Set cmdProc = Server.CreateObject("ADODB.Command")
		Set cmdProc.ActiveConnection = objConnection
		
		'CALDRE doesn't have to wait to start the final exams
		'If Session("UserID") = "19bdd9b77e4c110abe24ad1s" Then
		If Session("UserID") = "13ee41067e6a1b0a8fca4ecs" Then
            cmdProc.CommandText = "sp_RetrieveCEAssessments_REMOVEWHENDREISDONE"
        Else
            'If InStr(Request.ServerVariables("PATH_INFO"), "development") > 0 Then
            '	cmdProc.CommandText = "sp_RetrieveCEAssessments_TempUntilDREApprovesInteractiveModule"
            'Else
            cmdProc.CommandText = "sp_RetrieveCEAssessments"
            'End If
        End If

        cmdProc.CommandType = adCmdStoredProc
		cmdProc.Parameters.Append(cmdProc.CreateParameter("@UserID", adVarChar, adParamInput, 24, strUserID))
		cmdProc.Parameters.Append(cmdProc.CreateParameter("@ClassID", adVarChar, adParamInput, 24, strClassID))

		Set objRecordSet = cmdProc.Execute()

		If Err.Number <> 0 Then Exit Function
		strResult = ""
		blnShowResumeMessage = True
		
		''Response.Write("<br><br><br><br>")

		If Not objRecordSet.EOF Then
			
			strCourseKeySave = ""

			Do While Not objRecordSet.EOF
				
				strCourseID = Var2Str(objRecordSet("CourseID"))
				strExamName = Replace(Var2Str(objRecordSet("ExamName")), "CE - ", "")
				strHours = Var2Str(objRecordSet("Hours"))
				strQuizID = Var2Str(objRecordSet("QuizID"))
				strQuizName = Var2Str(objRecordSet("QuizName"))
				strQuizNumber = Var2Str(objRecordSet("QuizNumber"))
				strQuizStatus = Var2Str(objRecordSet("QuizStatus"))
				strCourseMaterial = Var2Str(objRecordSet("CourseMaterial"))
				strFinalExamID = Var2Str(objRecordSet("FinalExamID"))
				strFinalExamName = Var2Str(objRecordSet("FinalExamName"))
				strEnrollmentDate = Var2Str(objRecordSet("EnrollmentDate"))
				strCompletedDate = Var2Str(objRecordSet("CompletedDate"))
				strQuestionCount = Var2Str(objRecordSet("QuestionCount"))
				strTimeAllowed = Var2Str(objRecordSet("TimeAllowed"))
				strFinalExamStatus = Var2Str(objRecordSet("FinalExamStatus"))
				strResumeDate = Var2Str(objRecordSet("ResumeDate"))
				
				'SHOW RESUME MESSAGE IF STUDENT HAS TAKEN MORE THAN 15 CREDIT HOURS IN THE PAST 24 HOURS
				If Len(strResumeDate) > 0 Then
					If blnShowResumeMessage = True Then
						strResult = strResult & "<tr><td style=""color:red; text-align:center;"" colspan=""5"">" & strResumeDate & "<br><br></td></tr>"
						blnShowResumeMessage = False
					End If
				End If

				'COURSE TITLE CELL (row is opened below, after any pending final-exam row)
				If strCourseKeySave <> strCourseID Then
					
					If strCourseKeySave <> "" Then
						
						'WRITE OUT FINAL EXAM (Exam Passing Practice)
						strResult = strResult & "<tr><td class=""ce-x"">&nbsp;</td><td class=""ce-x"">&nbsp;</td>"

						'Final exam name and link
						If finalExamStatusSave = "Enabled" And finalExamNameSave <> "" Then
							
							strResult = strResult & "<td><a class='ce-btn' href='" & CEAttr("ceagreement.asp?CE=Y&Quiz=N&ExamID=" & finalExamIDSave & "&ExamName=" & Server.URLEncode(examNameSave)) & "'>" & finalExamNameSave & "</a></td>"

						ElseIf InStr(finalExamStatusSave, "Disabled") > 0 Then
							
							If finalExamNameSave = "" Then
								strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
							Else
								strResult = strResult & "<td><span class='ce-btn disabled'>" & finalExamNameSave & "</span></td>"
							End If
							
						Else
							If finalExamNameSave = "" Then
								strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
							Else
								strResult = strResult & "<td>" & finalExamNameSave & "</td>"
							End If
						End If

						'Time allowed
						If finalExamNameSave = "" Then
							strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
						Else
							strResult = strResult & "<td>" & timeAllowedSave & "</td>"
						End If

						'Final exam status
						If finalExamNameSave = "" Then
							strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
						Else
							If InStr(finalExamStatusSave, "Enabled") = 0 Then
								strResult = strResult & "<td style=""font-size:14px"">" & CEStatus(finalExamStatusSave) & "</td>"
							End If
						End If

						strResult = strResult & "</tr>"

						If finalExamNameSave <> "" Then
							strResult = strResult & "<tr><td class=""ce-x"" colspan=""5""><br></td></tr>"
						End If
					End If

					'START TABLE ROW (first row of a course gets the section divider)
					strResult = strResult & "</tbody><tbody class=""ce-group""><tr class=""ce-start"">"
					'If strHours = "" Then
						strResult = strResult & "<td><b class='ce-title'>" & strExamName & "</b></td>"
					'Else
					'	strResult = strResult & "<td><b class='ce-title'>" & strExamName & "</b> (" & strHours & " hours)" & "</td>"
					'End If

				Else
					'START TABLE ROW
					strResult = strResult & "<tr>"
					If strQuizName = "Interactive Module" Then
						strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
					Else
						intQuizNumber = CInt(Replace(Replace(strQuizName, "Chapter ", ""), " Quiz", ""))
						'If intQuizNumber >= 2 Then
						If intQuizNumber = 2 Then
							strResult = strResult & "<td>(" & strHours & " hours)" & "</td>"
						Else
							strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
						End If
					End If
				End If

				'COURSE MATERIAL CELL
				If strCourseKeySave <> strCourseID Then
					If strCourseMaterial <> "" Then
						strCourseMaterial = "<td style=""font-size:14px""><a class='ce-btn mat' href='" & CEAttr(g_strUploadFilesURL & "/" & strCourseMaterial) & "' target='_blank' rel='noopener'>" & CEIcon("pdf") & "Textbook</a></td>"
					Else
						'Intro
						If strQuizStatus = "Completed" Then
							strCourseMaterial = "<td class=""ce-x"">&nbsp;</td><td>Introduction</td><td class=""ce-x"">&nbsp;</td>"
						Else
							strCourseMaterial = "<td colspan=""3""><a href=""CEIntro.asp"" style=""font-weight:bold"" id=""blinking-text"">" & "START HERE (CLICK HERE for Introduction)" & "</a></td>"
						End If
					End If
				Else
					If strQuizName = "Chapter 2 Quiz" Then
						strCourseMaterial = "<td style=""font-size:14px""><a class='ce-btn' href='" & CEAttr("SoundCloudXref.asp?Course=" & strExamName) & "'>" & CEIcon("audio") & "Audio</a></td>"
					Else
						strCourseMaterial = "<td class=""ce-x"">&nbsp;</td>"
					End If
				End If
				
				strResult = strResult & strCourseMaterial
				
				'QUIZZES (Exam Passing Lessons)
				If strExamName <> "Intro" Then
					
					If strQuizStatus = "Enabled" Then
						strExamAndQuizName = strExamName & " " & strQuizName
						
						If strExamName = "Fair Housing" And strQuizName = "Interactive Module" Then
							strResult = strResult & "<td><a href=""messageboard.asp"">" & strQuizName & "</a></td>"
						Else
							If InStr(Request.ServerVariables("SERVER_NAME"), "localhost") > 0 Then
								strResult = strResult & "<td><a href=""http://localhost:4200/collegecourseexams?CE=Y&Quiz=Y&QuizID=" & strQuizID & "&QuizName=" & strExamAndQuizName & """>" & strQuizName & "</a></td>"
							Else
								strResult = strResult & "<td><a href=""collegecourseexams?CE=Y&Quiz=Y&QuizID=" & strQuizID & "&QuizName=" & strExamAndQuizName & """>" & strQuizName & "</a></td>"
							End If
						End If


					Else
						strResult = strResult & "<td>" & strQuizName & "</td>"
					End If
					
				End If

				'TIME ALLOWED CELL
				If strExamName <> "Intro" Then
					strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
				End If
				
				'STATUS CELL
				If strQuizStatus = "Completed" Then
					strResult = strResult & "<td style=""font-size:14px"">" & strQuizStatus & "</td>"
				Else
					strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
				End If
				
				'END TABLE ROW
				strResult = strResult & "</tr>"

				strCourseKeySave = strCourseID
				examNameSave = strExamName
				finalExamIDSave = strFinalExamID
				finalExamNameSave = strFinalExamName
				timeAllowedSave = strTimeAllowed
				finalExamStatusSave = strFinalExamStatus

				objRecordSet.MoveNext
				
			Loop
			
			'WRITE OUT TRAILING FINAL EXAM (Exam Passing Practice)
			strResult = strResult & "<tr><td class=""ce-x"">&nbsp;</td><td class=""ce-x"">&nbsp;</td>"
			
			''Response.Write("finalExamStatusSave = " & finalExamStatusSave & "<br>")
			''Response.Write("examNameSave = " & examNameSave & "<br>")
			
			'FINAL EXAMS (Exam Passing Practice)
			If finalExamStatusSave = "Enabled" And finalExamNameSave <> "" Then

				strResult = strResult & "<td><a class='ce-btn' href='" & CEAttr("ceagreement.asp?CE=Y&Quiz=N&ExamID=" & finalExamIDSave & "&ExamName=" & examNameSave) & "'>" & finalExamNameSave & "</a></td>"

			ElseIf InStr(finalExamStatusSave, "Disabled") > 0 Then
				If finalExamNameSave = "" Then
								strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
							Else
								strResult = strResult & "<td><span class='ce-btn disabled'>" & finalExamNameSave & "</span></td>"
							End If
			Else
				If finalExamNameSave = "" Then
					strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
				Else
					strResult = strResult & "<td>" & finalExamNameSave & "</td>"
				End If
			End If

			'TIME ALLOWED CELL
			If finalExamNameSave = "" Then
				strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
			Else
				strResult = strResult & "<td>" & timeAllowedSave & "</td>"
			End If

			'STATUS CELL
			If finalExamStatusSave = "Enabled" Then
				strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
			Else
				strResult = strResult & "<td style=""font-size:14px"">" & CEStatus(finalExamStatusSave) & "</td>"
			End If

			'END TABLE ROW
			strResult = strResult & "</tr>"
		
		End If
		
		objRecordSet.Close
		Set objRecordSet = Nothing

		strResult = strResult & "<tr><td class=""ce-x""><br><br></td></tr>"

		GetAllAssessments = strResult
		
	End Function
	
	Function GetEthicsAssessments(objConnection, strUserID, strClassID)
		
		Response.Cookies("UserID") = Session("UserID")

		Set cmdProc = Server.CreateObject("ADODB.Command")
		Set cmdProc.ActiveConnection = objConnection
		cmdProc.CommandText = "sp_RetrieveEthicsAssessments"

		cmdProc.CommandType = adCmdStoredProc
		cmdProc.Parameters.Append(cmdProc.CreateParameter("@UserID", adVarChar, adParamInput, 24, strUserID))
		cmdProc.Parameters.Append(cmdProc.CreateParameter("@ClassID", adVarChar, adParamInput, 24, strClassID))

		Set objRecordSet = cmdProc.Execute()

		If Err.Number <> 0 Then Exit Function
		strResult = ""
		
		If Not objRecordSet.EOF Then
			
			strCourseKeySave = ""

			Do While Not objRecordSet.EOF
				
				strCourseID = Var2Str(objRecordSet("CourseID"))
				strExamName = Replace(Var2Str(objRecordSet("ExamName")), "CE - ", "")
				strHours = Var2Str(objRecordSet("Hours"))
				strQuizID = Var2Str(objRecordSet("QuizID"))
				strQuizName = Var2Str(objRecordSet("QuizName"))
				strQuizNumber = Var2Str(objRecordSet("QuizNumber"))
				strQuizStatus = Var2Str(objRecordSet("QuizStatus"))
				strCourseMaterial = Var2Str(objRecordSet("CourseMaterial"))
				strFinalExamID = Var2Str(objRecordSet("FinalExamID"))
				strFinalExamName = Var2Str(objRecordSet("FinalExamName"))
				strEnrollmentDate = Var2Str(objRecordSet("EnrollmentDate"))
				strCompletedDate = Var2Str(objRecordSet("CompletedDate"))
				strQuestionCount = Var2Str(objRecordSet("QuestionCount"))
				strTimeAllowed = Var2Str(objRecordSet("TimeAllowed"))
				strFinalExamStatus = Var2Str(objRecordSet("FinalExamStatus"))

				'START TABLE ROW (first row of a course gets the section divider)
				If strCourseKeySave <> strCourseID Then
					strResult = strResult & "</tbody><tbody class=""ce-group""><tr class=""ce-start"">"
				Else
					strResult = strResult & "<tr>"
				End If
				
				'COURSE TITLE CELL
				If strCourseKeySave <> strCourseID Then
					If strHours = "" Then
						strResult = strResult & "<td><b class='ce-title'>" & strExamName & "</b></td>"
					Else
						strResult = strResult & "<td><b class='ce-title'>" & strExamName & "</b> (" & strHours & " hours)" & "</td>"
					End If
				Else
					intQuizNumber = CInt(Replace(Replace(strQuizName, "Chapter ", ""), " Quiz", ""))
					If intQuizNumber >= 2 Then
						strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
					End If
				End If

				'COURSE MATERIAL CELL
				If strCourseKeySave <> strCourseID Then
					If strCourseMaterial <> "" Then
						strCourseMaterial = "<a class='ce-btn mat' href='" & CEAttr(g_strUploadFilesURL & "/" & strCourseMaterial) & "' target='_blank' rel='noopener'>" & CEIcon("pdf") & "Textbook</a>"
					Else
						'Intro
						strCourseMaterial = "&nbsp"
					End If
				Else
					strCourseMaterial = "&nbsp;"
				End If
				
				strResult = strResult & "<td style=""font-size:14px"">" & strCourseMaterial & "</td>"
				
				'QUIZZES (Exam Passing Lessons)
				If strQuizStatus = "Enabled" Then
					strExamAndQuizName = strExamName & " " & strQuizName
					strResult = strResult & "<td><a href=""CollegeCourseExams?CE=Y&Quiz=Y&QuizID=" & strQuizID & "&QuizName=" & strExamAndQuizName & """>" & strQuizName & "</a></td>"
				Else
					strResult = strResult & "<td>" & strQuizName & "</td>"
				End If

				'TIME ALLOWED CELL
				strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
				
				'STATUS CELL
				If strQuizStatus = "Completed" Then
					strResult = strResult & "<td>" & strQuizStatus & "</td>"
				Else
					strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
				End If
				
				'END TABLE ROW
				strResult = strResult & "</tr>"

				strCourseKeySave = strCourseID
				examNameSave = strExamName
				finalExamIDSave = strFinalExamID
				finalExamNameSave = strFinalExamName
				timeAllowedSave = strTimeAllowed
				finalExamStatusSave = strFinalExamStatus

				objRecordSet.MoveNext
				
			Loop
			
			'WRITE OUT TRAILING FINAL EXAM (Exam Passing Practice)
			strResult = strResult & "<tr><td class=""ce-x"">&nbsp;</td><td class=""ce-x"">&nbsp;</td>"

			If finalExamStatusSave = "Enabled" And finalExamNameSave <> "" Then
				strResult = strResult & "<td><a class='ce-btn' href='" & CEAttr("ceagreement.asp?CE=Y&Quiz=N&ExamID=" & finalExamIDSave & "&ExamName=" & examNameSave) & "'>" & finalExamNameSave & "</a></td>"
			ElseIf InStr(finalExamStatusSave, "Disabled") > 0 Then
				If finalExamNameSave = "" Then
								strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
							Else
								strResult = strResult & "<td><span class='ce-btn disabled'>" & finalExamNameSave & "</span></td>"
							End If
			Else
				If finalExamNameSave = "" Then
					strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
				Else
					strResult = strResult & "<td>" & finalExamNameSave & "</td>"
				End If
			End If

			If finalExamNameSave = "" Then
				strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
			Else
				strResult = strResult & "<td>" & timeAllowedSave & "</td>"
			End If

			If finalExamNameSave = "" Then
				strResult = strResult & "<td class=""ce-x"">&nbsp;</td>"
			Else
				strResult = strResult & "<td>" & CEStatus(finalExamStatusSave) & "</td>"
			End If

			strResult = strResult & "</tr>"
		
		End If
		
		objRecordSet.Close
		Set objRecordSet = Nothing

		strResult = strResult & "<tr><td class=""ce-x""><br><br></td></tr>"

		GetEthicsAssessments = strResult
		
	End Function
	
	Function GetCEOrderDate(objConnection, strUserID, strContinuingEducationClassID)
		
		strSQL = _
		"Select Top 1 " & _
		"	Case " & _
		"		When s.CompletedDate Is Null Then " & _
		"			Case " & _
		"				When DateDiff(d, o.Date, GetDate()) > 365 Then 'More than a year' " & _
		"				Else 'Less than a year' " & _
		"			End " & _
		"		When DateDiff(d, o.Date, s.CompletedDate) > 365 Then 'More than a year' " & _
		"		Else 'Less than a year' " & _
		"	End 'Result' " & _
		"From Orders o " & _
		"Inner Join Orders2Classes o2c On o2c.OrderID = o.OrderID " & _
		"Left Join PracticeExamSessions s On s.UserID = o.UserID " & _
		"Where o.UserID = " & StrToDB (strUserID) & " " & _
		"And o2c.ClassID = '" & strContinuingEducationClassID & "' " & _
		"Order By o.Date Desc "
		
		'Response.Write(strSQL)

		GetCEOrderDate = GetValuesBySQL(objConnection, strSQL)
		
	End Function
	
	Sub Main (objConnection)
		
		'Kent Debug
		'Stop

		strTemplate = "\public\main.tpl"

		strUserID = Session("UserID")
		strBodyContent = ""
		strErrorMessage = ""
        strContinuingEducationClassID = "191c39cb7de20c0ef6fea12c"
        strDisclosureObligationsClassID = "006ff55f7e911b0ebd0020bc"
		Session("blnCE") = False
		Session("blnDisclosureObligations") = False
		
		Session("CEOrderDate") = GetCEOrderDate(objConnection, strUserID, strContinuingEducationClassID)
		Session("DisclosureObligationsOrderDate") = GetCEOrderDate(objConnection, strUserID, strDisclosureObligationsClassID)

        If Session("CEOrderDate") <> "" Then
            Session("blnCE") = True
        End If

    If Session("DisclosureObligationsOrderDate") <> "" Then
			Session("blnDisclosureObligations") = True
		End If

		If Session("blnCE") = True Then
			strHeader = "Continuing Education Courses"
		ElseIf Session("blnDisclosureObligations") = True Then
			strHeader = "Disclosure Obligations Class"
		Else
			strHeader = "Continuing Education Courses"
		End If

		Response.Cookies("CEFlag") = True
		
		strBodyContent = _
		"<section class=""KentTestContainerBody"">" & _
			"<div>" & _
				"<p class=""KentText"">" & strHeader & "</p>" & _
			"</div>" & _
		"</section><!-- /.KentTestContainerBody-->" & _
		
		"<section class=""collegeCoursesMainBody"">" & _
			"<article class=""textbooksBlock"">" & _
				"<div class=""KentBlockRight"">" & CEStyles()
					
					If Session("CEOrderDate") = "" Then
						If Session("DisclosureObligationsOrderDate") = "" Then
							strBodyContent = strBodyContent & "<p class=""TheFontThomasUses"">You have not registered for the Lumbleau Continuing Education Course.</p>"
						End If
					End If

                    If Session("blnDisclosureObligations") = True Then
						'If DateDiff("d", Session("DisclosureObligationsOrderDate"), Now) > 365 Then
						If Session("DisclosureObligationsOrderDate") = "More than a year" Then
							'Student ordered the course over a year ago, and thus is locked out of this page
							If Session("blnCE") = True Then
								'If DateDiff("d", Session("CEOrderDate"), Now) > 365 Then
								If Session("CEOrderDate") = "More than a year" Then
									strBodyContent = strBodyContent & "<p class=""TheFontThomasUses"">You have waited more than a year since registering for the Continuing Education Course.<br><br>Please call 877-635-9944.</p>"
								Else
									strBodyContent = strBodyContent & "<p class=""TheFontThomasUses"">You have waited more than a year since registering for the Disclosure Obligations class.<br><br>Please call 877-635-9944.</p>"
								End If
							Else
								strBodyContent = strBodyContent & "<p class=""TheFontThomasUses"">You have waited more than a year since registering for the Disclosure Obligations class.<br><br>Please call 877-635-9944.</p>"
							End If
							Session("blnDisclosureObligations") = False
						End If
					End If

					If Session("blnDisclosureObligations") = True Or Session("blnCE") = True Then
						
						'HEADER FOR CE COURSES
						strBodyContent = strBodyContent & "<table class=""KentTable ce-table"" width=""100%"" cellpadding=""10"" cellspacing=""0"" border=""0""><tbody>"

						strBodyContent = strBodyContent & "<tr class=""ce-head""><td valign=""bottom"" class=""KentBold"">" & _
							"Course&nbsp;Title" & _
							"</td><td align=""left"" valign=""bottom"" class=""KentBold"">" & _
							"Course&nbsp;Material&nbsp;" & _
							"</td><td align=""left"" valign=""bottom"" class=""KentBold"">" & _
							"Quiz/Final&nbsp;Exam" & _
							"</td>" & _
							"<td align=""left"" valign=""bottom"" class=""KentBold"">" & _
							"Time&nbsp;Allowed" & _
							"</td><td align=""left"" valign=""bottom"" class=""KentBold"">" & _
							"&nbsp;Status" & _
							"</td></tr>"
						

					End If

					If Session("blnCE") = True Then
						strBodyContent = strBodyContent & GetAllAssessments(objConnection, strUserID, strContinuingEducationClassID)
					End If

                    If Session("blnDisclosureObligations") = True Then
                        strBodyContent = strBodyContent & GetEthicsAssessments(objConnection, strUserID, strDisclosureObligationsClassID)
                    End If

                    'FOOTER
                    If Session("blnDisclosureObligations") = True Or Session("blnCE") = True Then
						strBodyContent = strBodyContent & "</tbody><tbody class=""ce-group""><tr class=""ce-start""><td colspan=""5"">"
                        strBodyContent = strBodyContent & "<a href=""Customer.asp?ContentID=24977d307d190a117dd5042c"">Print Course Certificates</a>"
                        strBodyContent = strBodyContent & "<br><br><br></td></tr>"
                        strBodyContent = strBodyContent & "</tbody></table>"
					End If
		
				strBodyContent = strBodyContent & "</div><!-- /.KentBlockRight-->" & _
			"</article><!-- /.textbooksBlock-->" & _
		"</section><!-- /.collegeCoursesMainBody-->"

		CreatePublicPage objConnection, strTemplate, strBodyContent, strHeader
			
		objConnection.Close
		
	End Sub
	
	Global "Main (objConnection)", true
	
%>
<!-- #include file="Includes/end.asp" -->