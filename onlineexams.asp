<!-- #include file="Includes/begin.asp" -->
<%
'------------------------------------------------------------
' Course Materials card (icon + title + description + button)
'------------------------------------------------------------
Dim g_blnCMStylesWritten
g_blnCMStylesWritten = False

Function CourseMaterialsStyles()
    If g_blnCMStylesWritten Then
        CourseMaterialsStyles = ""
        Exit Function
    End If
    g_blnCMStylesWritten = True

    CourseMaterialsStyles = _
        "<style>" & _
        ".cm-box{display:block!important;box-sizing:border-box;width:100%;max-width:none;margin:12px 0 24px!important;padding:0!important;border:1px solid #e3ddd3!important;border-radius:10px;background:#fff!important;overflow:hidden;font-family:Arial,Helvetica,sans-serif;}" & _
        ".cm-box h3.cm-header{margin:0!important;padding:10px 16px!important;border:none;border-bottom:1px solid #e3ddd3;background:#faf6ee!important;font-family:Arial,Helvetica,sans-serif!important;font-size:15px;font-weight:bold;line-height:1.3;color:#1f2d3d;}" & _
        ".cm-item{display:flex;align-items:center;gap:14px;padding:12px 16px;border-bottom:1px solid #f1ece4;}" & _
        ".cm-item:last-child{border-bottom:none;}" & _
        ".cm-icon{flex:0 0 40px;width:40px;height:40px;border-radius:8px;display:flex;align-items:center;justify-content:center;}" & _
        ".cm-icon svg{width:22px;height:22px;}" & _
        ".cm-icon.pdf{background:#fbe4dc;color:#c0583f;}" & _
        ".cm-icon.audio{background:#dcefe3;color:#2f7a4f;}" & _
        ".cm-text{flex:1;min-width:0;}" & _
        ".cm-title{font-size:14px;font-weight:bold;color:#1f2d3d;}" & _
        ".cm-desc{font-size:12px;color:#5b6b7c;margin-top:2px;}" & _
        "a.cm-btn,a.cm-btn:visited{flex:0 0 auto;display:inline-block;padding:7px 16px;border:1px solid #9fd0db;border-radius:6px;font-size:13px;font-weight:bold;color:#1a5a68;background:#dbeff3;text-decoration:none;white-space:nowrap;}" & _
        "a.cm-btn:hover{background:#c6e6ed;color:#1a5a68;text-decoration:none;}" & _
        "a.cm-btn.audio,a.cm-btn.audio:visited{border-color:#a9d3b8;color:#1e5135;background:#dcefe3;}" & _
        "a.cm-btn.audio:hover{background:#c9e6d4;color:#1e5135;}" & _
        "h2.ex-course-title{max-width:none;margin:8px 0 10px;padding:16px 0 0;border-top:2px solid #e3ddd3;font-family:Arial,Helvetica,sans-serif;font-size:18px;font-weight:bold;line-height:1.3;color:#1f2d3d;}" & _
        ".ex-row{display:block!important;float:none!important;box-sizing:border-box;width:100%!important;max-width:none!important;margin:8px 0!important;padding:0!important;}" & _
        ".ex-btn,a.ex-btn,a.ex-btn:visited{display:inline-block!important;float:none!important;position:static!important;box-sizing:border-box;width:auto!important;max-width:100%;height:auto!important;margin:0!important;padding:10px 16px!important;border:1px solid #a9d3b8;border-radius:8px;font-family:Arial,Helvetica,sans-serif;font-size:14px;font-weight:bold;line-height:1.4;text-align:left;color:#1e5135;background:#dcefe3;text-decoration:none;}" & _
        "a.ex-btn:hover{background:#c9e6d4;color:#1e5135;text-decoration:none;}" & _
        ".ex-btn.disabled{border-color:#efb4a3;color:#8f3b27;background:#fbe4dc;cursor:not-allowed;}" & _
        ".ex-btn.locked{border-color:#d3d1c7;color:#5f5e5a;background:#efede8;cursor:not-allowed;}" & _
        ".ex-badge{display:inline-block!important;float:none!important;position:static!important;width:auto!important;height:auto!important;margin:0 0 0 8px!important;padding:2px 10px;border:1px solid #a9d3b8;border-radius:999px;font-family:Arial,Helvetica,sans-serif;font-size:12px;font-weight:bold;line-height:1.5;color:#1e5135;background:#dcefe3;vertical-align:middle;}" & _
        "@media (max-width:480px){.cm-item{flex-wrap:wrap;}a.cm-btn{width:100%;text-align:center;}}" & _
        "</style>"
End Function

Function ExamButton(strExamName, strExamID)
    'Exam is available: sage green button, full width of the materials box
    ExamButton = "<div class='ex-row'><a class='ex-btn' href='CEAgreement.asp?ExamName=" & Server.URLEncode(strExamName) & "&amp;ExamID=" & Server.URLEncode(strExamID) & "'>Start Exam - " & Server.HTMLEncode(strExamName) & "</a></div>"
End Function

Function ExamDisabled(strExamName, strReason)
    'Exam is disabled: soft salmon, not clickable
    ExamDisabled = "<div class='ex-row'><div class='ex-btn disabled'>" & Server.HTMLEncode(strExamName & " (" & strReason & ")") & "</div></div>"
End Function

Function ExamLocked(strExamName)
    'Exam not clickable yet (e.g. interactive module not finished): soft gray
    ExamLocked = "<div class='ex-row'><div class='ex-btn locked'>" & Server.HTMLEncode(strExamName) & "</div></div>"
End Function

Function CompletedLine(strName, strCompletedText)
    'Item finished: name followed by a sage "Completed" badge
    CompletedLine = "<div class='ex-row' style='font-family:Arial,Helvetica,sans-serif;font-size:14px;'>" & Server.HTMLEncode(strName) & "<span class='ex-badge'>" & Server.HTMLEncode(strCompletedText) & "</span></div>"
End Function

Function CourseMaterialsHTML(strClassID)

    Dim strFolder, strPDF, strTextbookTitle, strAudioTitle, strAudioCourse
    Dim strIconPDF, strIconAudio, strHTML

    Select Case strClassID
        Case "03a5d1897ea4160eaa34e01c"  'Loan Brokering (AKA Mortgage Lending)
            strFolder = "loanbrokering" : strPDF = "LoanBrokering.pdf"
            strTextbookTitle = "Mortgage Loan Brokering Textbook"
            strAudioTitle = "Mortgage Loan Brokering Audio" : strAudioCourse = "College Mortgage Loan Brokering"
        Case "3ac5d9417e790510f7aabdcc"  'Real Estate Appraisal
            strFolder = "appraisal" : strPDF = "Appraisal.pdf"
            strTextbookTitle = "Appraisal Textbook"
            strAudioTitle = "Appraisal Audio" : strAudioCourse = "College Appraisal"
        Case "357fbc2d7ea515100494040c"  'Finance (no audio)
            strFolder = "finance" : strPDF = "RealEstateFinance.pdf"
            strTextbookTitle = "Finance Textbook"
        Case "36bda8e07e341e069a714ddc"  'Property Management (no audio)
            strFolder = "pmanagement" : strPDF = "PropertyManagement.pdf"
            strTextbookTitle = "Property Management Textbook"
        Case "2a355dcb7eab051313f5b86c", "29275b827e3510085bd0827c"  'Legal Aspects - new and old ClassID (no audio)
            strFolder = "legalaspects" : strPDF = "LegalAspectsofRealEstate.pdf"
            strTextbookTitle = "Legal Aspects of Real Estate Textbook"
        Case "2defbda27e360a09a9dc95ec"  'Real Estate Practice
            strFolder = "practice" : strPDF = "RealEstatePractice.pdf"
            strTextbookTitle = "Real Estate Practice Textbook"
            strAudioTitle = "Real Estate Practice Audio" : strAudioCourse = "College Practice"
        Case "0a99f2877e450b089de630ac"  'Real Estate Principles
            strFolder = "principles" : strPDF = "RealEstatePrinciples.pdf"
            strTextbookTitle = "Real Estate Principles Textbook"
            strAudioTitle = "Real Estate Principles Audio" : strAudioCourse = "College Principles"
        Case "288ac58c7e4a010ccd4d581c"  'Escrow
            strFolder = "escrow" : strPDF = "Escrow.pdf"
            strTextbookTitle = "Escrow Textbook"
            strAudioTitle = "Real Estate Escrow Audio" : strAudioCourse = "College Escrow"
        Case "162521d47e230a0a306c327c"  'Economics
            strFolder = "economics" : strPDF = "RealEstateEconomics.pdf"
            strTextbookTitle = "Economics Textbook"
            strAudioTitle = "Real Estate Economics Audio" : strAudioCourse = "College Economics"
        Case Else
            CourseMaterialsHTML = ""    'No materials for this class - show nothing
            Exit Function
    End Select

    'Inline SVG icons (no icon library needed)
    strIconPDF = "<svg viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'>" & _
        "<path d='M14 3v4a1 1 0 0 0 1 1h4'/><path d='M5 12v-7a2 2 0 0 1 2 -2h7l5 5v4'/>" & _
        "<path d='M5 18h1.5a1.5 1.5 0 0 0 0 -3h-1.5v6'/><path d='M17 18h2'/><path d='M20 15h-3v6'/>" & _
        "<path d='M11 15v6h1a2 2 0 0 0 2 -2v-2a2 2 0 0 0 -2 -2h-1z'/></svg>"

    strIconAudio = "<svg viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'>" & _
        "<path d='M4 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/>" & _
        "<path d='M15 15a2 2 0 0 1 2 -2h1a2 2 0 0 1 2 2v3a2 2 0 0 1 -2 2h-1a2 2 0 0 1 -2 -2z'/>" & _
        "<path d='M4 15v-3a8 8 0 0 1 16 0v3'/></svg>"

    strHTML = CourseMaterialsStyles() & _
        "<div class='cm-box'>" & _
            "<h3 class='cm-header'>Course Materials</h3>" & _
            "<div class='cm-item'>" & _
                "<div class='cm-icon pdf'>" & strIconPDF & "</div>" & _
                "<div class='cm-text'>" & _
                    "<div class='cm-title'>" & Server.HTMLEncode(strTextbookTitle) & "</div>" & _
                    "<div class='cm-desc'>PDF &middot; read online or save for offline study</div>" & _
                "</div>" & _
                "<a class='cm-btn' href='" & g_strPrivateURL & "/slideshow/" & strFolder & "/" & strPDF & "' target='_blank' rel='noopener'>Download</a>" & _
            "</div>"

    If Len(strAudioCourse) > 0 Then
        strHTML = strHTML & _
            "<div class='cm-item'>" & _
                "<div class='cm-icon audio'>" & strIconAudio & "</div>" & _
                "<div class='cm-text'>" & _
                    "<div class='cm-title'>" & Server.HTMLEncode(strAudioTitle) & "</div>" & _
                    "<div class='cm-desc'>Listen on the go</div>" & _
                "</div>" & _
                "<a class='cm-btn audio' href='SoundCloudCollege.asp?Course=" & Server.URLEncode(strAudioCourse) & "'>Listen</a>" & _
            "</div>"
    End If

    strHTML = strHTML & "</div>"

    CourseMaterialsHTML = strHTML

End Function

Function ShowOnlineExams(objConnection, strUserID, strTempLicenseExamDate, strRegistrationDate)

    strSQL = "SELECT Distinct " & _
        "c.SortOrder, " & _
        "c.ClassID, " & _
        "c.ClassName, " & _
        "1 AS [Type], " & _
        "es.StartDate, " & _
        "es.AttemptNumber, " & _
        "( " & _
        "Select Count(*) " & _
        "From InteractiveQuestion i " & _
        "Inner Join MessageBoard m On m.InteractiveQuestionID = i.InteractiveQuestionID " & _
        "Where m.UserID = " & StrToDB(strUserID) & " " & _
        "And i.REPractice = 1 " & _
        "And m.AnswerText Is Not Null " & _
        ") 'InteractiveModuleComplete' " & _
        "FROM " & _
        "Classes c, " & _
        "Orders2Classes o2c, " & _
        "Orders o, " & _
        "Classes2OnlineExams c2e, " & _
        "OnlineExamSessions es " & _
        "WHERE c.IsActive = 1 " & _
        "AND o.IsSuccessful = 1 " & _
        "AND c.ClassID = o2c.ClassID " & _
        "AND o2c.OrderID = o.OrderID " & _
        "AND o2c.ClassID = c2e.ClassID " & _
        "AND c2e.ExamID = es.ExamID " & _
        "AND es.UserID = o.UserID " & _
        "AND o.UserID = " & StrToDB(strUserID) & " " & _
        "ORDER BY c.SortOrder"

	set objRecordSet = RecordSetOpen (objConnection, strSQL, "", "", "", "")

	If Err.Number <> 0 Then Exit Function

    If Not objRecordSet.EOF Then

        strClassIDPrev = ""
        strResult = strResult & CourseMaterialsStyles()

        Do While Not objRecordSet.EOF

            strClassID = Var2Str(objRecordSet("ClassID"))
            strClassName = Var2Str(objRecordSet("ClassName"))
            strType = Var2Str(objRecordSet("Type"))
            strAttemptNumber = Var2Str(objRecordSet("AttemptNumber"))

            If strClassID <> strClassIDPrev Then

                If strType = "2" Then
                    strSQL = "SELECT e.ExamID, e.ExamName, NULL AS [StartDate], NULL AS [CompletedDate], 0 AS [IsStarted] FROM OnlineExams e INNER JOIN Classes2OnlineExams c2e ON e.ExamID = c2e.ExamID WHERE e.IsActive = 1 AND c2e.ClassID = " & StrToDB(strClassID) & " ORDER BY e.ExamName"
                Else
                    strSQL = "SELECT e.ExamID, e.ExamName, es.StartDate, es.CompletedDate, [IsStarted] = CASE WHEN EXISTS (SELECT TOP 1 a.ExamID FROM OnlineExamSessionAnswers a WHERE a.UserID = " & StrToDB(strUserID) & " AND a.ExamID = e.ExamID) THEN 1 ELSE 0 END FROM (OnlineExams e INNER JOIN Classes2OnlineExams c2e ON e.ExamID = c2e.ExamID) INNER JOIN OnlineExamSessions es ON e.ExamID = es.ExamID AND es.UserID = " & StrToDB(strUserID) & " WHERE e.IsActive = 1 AND c2e.ClassID = " & StrToDB(strClassID) & " ORDER BY e.ExamName DESC"
                End If
					
				set objRecordSetExam = RecordSetOpen (objConnection, strSQL, "", "", "", "")
				If Err.Number <> 0 Then Exit Function

                If Not objRecordSetExam.EOF Then

                    strResult = strResult & "<div class=""KentBold""><h2 class=""ex-course-title"">" & Server.HTMLEncode(strClassName) & " Exam"

                    If strType = "2" Then
                        strResult = strResult & "&nbsp;&nbsp;<a href=""" & g_strPublicURL & "/ClassWizardBasket.asp?action=add&ClassID=" & strClassID & """>Buy Now</a>"
                    End If

                    strResult = strResult & "</h2></div>"

                    Do While Not objRecordSetExam.EOF

                        strExamID = Var2Str(objRecordSetExam("ExamID"))
                        strExamName = Var2Str(objRecordSetExam("ExamName"))
                        strStartDate = Var2Str(objRecordSetExam("StartDate"))
                        strCompletedDate = Var2Str(objRecordSetExam("CompletedDate"))
                        strIsStarted = Var2Str(objRecordSetExam("IsStarted"))

                        If Not IsDate(strStartDate) Then strStartDate = "1/1/2005"

                        If strClassName = "Real Estate Practice" Then
                            If objRecordSet("InteractiveModuleComplete") = 2 Then
                                strResult = strResult & CompletedLine("Real Estate Practice Interactive Module", "Completed")
                                strResult = strResult & "<p style=""font-size:10px;margin-left:20px"">(The Real Estate Practice Interactive Module meets DRE requirement <a href=""https://www.dre.ca.gov/files/pdf/faqs/FAQ_SB1495.pdf"">SB 1496</a> as of 1/1/2024. The interactive participatory component will have you roleplay as both a consumer and real estate professional. Once you complete this interactive exercise online, your final exam will be available and, upon passing, your completion certificate will be issued).<br><br></p>"
                            Else
                                strResult = strResult & "<p><a href=""MessageBoardREPractice.asp"">Real Estate Practice Interactive Module</a></p>"
                            End If
                        End If
                        
                        If strType = "2" Then
                            strResult = strResult & "<p>" & Server.HTMLEncode(strExamName) & "</p>"
                        ElseIf Len(strCompletedDate) > 0 Then
                            strResult = strResult & CompletedLine(strExamName, "Completed " & strCompletedDate)
                        ElseIf DateDiff("d", strStartDate, Date()) < 0 Then
                            strResult = strResult & ExamDisabled(strExamName, "Disabled to " & strStartDate)
                        ElseIf strAttemptNumber = "3" Then
                            strResult = strResult & ExamDisabled(strExamName, "Disabled permanently")
                        ElseIf strIsStarted = "1" Then

                            If objRecordSet("InteractiveModuleComplete") = 2 Then
                                strResult = strResult & ExamButton(strExamName, strExamID)
                            Else
                                strResult = strResult & ExamLocked(strExamName)
                            End If

                            If strAttemptNumber = "2" Then
                                'If the student failed his second attempt 18 days ago, but was allowed back in only to fail his first attempt today, we reset his attempt number to 1
                                strSQL = _
                                    "UPDATE OnlineExamSessions " & _
                                    "SET AttemptNumber = 1 " & _
                                    "WHERE UserID = '" & strUserID & "' " & _
                                    "AND ExamID = '" & strExamID & "'"
                            End If

                            objConnection.Execute(strSQL)

                        Else

                            If objRecordSet("InteractiveModuleComplete") = 2 Then
                                strResult = strResult & ExamButton(strExamName, strExamID)
                            Else
                                If strClassName = "Real Estate Practice" Then
                                    strResult = strResult & ExamLocked(strExamName)
                                Else
                                    strResult = strResult & ExamButton(strExamName, strExamID)
                                End If
                            End If

                            If strAttemptNumber = "2" Then
                                'If the student failed his second attempt 18 days ago, but was allowed back in only to fail his first attempt today, we reset his attempt number to 1
                                strSQL = _
                                    "UPDATE OnlineExamSessions " & _
                                    "SET AttemptNumber = 1 " & _
                                    "WHERE UserID = '" & strUserID & "' " & _
                                    "AND ExamID = '" & strExamID & "'"
                            End If

                            objConnection.Execute(strSQL)

                        End If

                        objRecordSetExam.MoveNext

                    Loop

                End If

                objRecordSetExam.Close

                If Session("UserID") = "13ee41067e6a1b0a8cd9c91s" Or Session("UserID") = "13ee41067e6a1b0a8fca4ecs" Then
                    'New ClassID
					strLegalAspectsClassID = "2a355dcb7eab051313f5b86c"
                Else
                    'Old ClassID
					strLegalAspectsClassID = "29275b827e3510085bd0827c"
                End If


                'Course Materials card (see CourseMaterialsHTML above)
                strResult = strResult & CourseMaterialsHTML(strClassID)

            End If

            strClassIDPrev = strClassID
            objRecordSet.MoveNext

        Loop

    End If

    objRecordSet.Close
	Set objRecordSet = Nothing
		
	ShowOnlineExams = strResult

End Function

'Only used for Gomer broker students
Function ShowClassInfo(objConnection, strUserID)

    strSQL = "" & _
        "Select " & _
        "	'College Equivalent Courses' 'Category', " & _
        "	s.CompletedDate, " & _
        "	s.certificate, " & _
        "	e.ExamID 'ExamID', " & _
        "	e.ExamName 'ExamName' " & _
        "From OnlineExamSessions s " & _
        "Inner Join OnlineExams e On e.ExamID = s.ExamID " & _
        "Where s.UserID = " & StrToDB(strUserID) & " " & _
        "And s.certificate Is Not Null " & _
        "And s.CompletedDate Is Not Null " & _
        "And s.Grade >= 70 " & _
        "Order By s.CompletedDate"

	Set objRecordSet = RecordSetOpen (objConnection, strSQL, "", "", "", "")
	If Err.Number <> 0 Then Exit Function

    If Not objRecordSet.EOF Then

        strColumnHeadings = "" & _
            "<div class=""divTableKent"">"

        strColumnHeadings = strColumnHeadings & "<h4 class=""supportBlockQuestionsCert"">College Equivalent Courses</h4>"
        strColumnHeadings = strColumnHeadings & "<div class=""supportBlockContentCert"">"
        strAllRows = "<table style=""margin-left:40px;""><tr><td><u>Completed Date</u>&nbsp;&nbsp;</td><td><u>Exam</u></td></tr>"
        strSaveDate = ""
            
        Do While Not objRecordSet.EOF
                
            strExamID = Var2Str(objRecordSet("ExamID"))
            strExamName = Var2Str(objRecordSet("ExamName"))
            strCompletedDate = Var2Str(objRecordSet("CompletedDate"))
            strCertificate = objRecordSet("certificate")
            strCertificate = Var2Str(strCertificate)
            strCategory = Var2Str(objRecordSet("Category"))

            If Len(strCompletedDate) = 0 Then
                strCompletedDate = "&nbsp;"
                strCertificate = ""
            Else
                strCompletedDate = Month(strCompletedDate) & "/" & Day(strCompletedDate) & "/" & Year(strCompletedDate)
                If Len(strCertificate) > 0 Then
                    '											ViewCertificate purposely left blank
                    strCertificate = "<a href=""Certificate.asp?ViewCertificate=&Success=true&UserID=" & strUserID & "&ExamID=" & strExamID & """ target=""_blank"">" & strExamName & "</a>"
                End If
            End If

			strLineBreak = ""

            strRow = strLineBreak & "<tr><td style=""text-align:right;padding-right:10px"">" & strCompletedDate & "</td><td>" & strCertificate & "</td></tr>"
            strAllRows = strAllRows & strRow
            strSaveDate = Mid(strCompletedDate, Len(strCompletedDate) - 4 + 1, 4)
                
            objRecordSet.MoveNext

        Loop

        strAllRows = strAllRows & "</table>"

        strResult = strColumnHeadings & strAllRows & "</div>" & "</div><div class=""divTableKent""><div class=""divTableCellLeftKent""><p>&nbsp;</p></div></div>"

	Else
		strResult = ""
	End If
			
	objRecordSet.Close
	set objRecordSet = Nothing

    ShowClassInfo = strResult

End Function

Function CheckLicenseExamDate(objConnection, strUserID, strLicenseExamDate, strRegistrationDate)
		
	Set cmdProc = Server.CreateObject("ADODB.Command")
	Set cmdProc.ActiveConnection = objConnection
	cmdProc.CommandText = "sp_CheckLicenseExamDate"
    cmdProc.CommandType = adCmdStoredProc
    cmdProc.Parameters.Append(cmdProc.CreateParameter("@UserID", adVarChar, adParamInput, 24, strUserID))

	Set objRecordSet = cmdProc.Execute()
	If Not objRecordSet.EOF Then
        CheckLicenseExamDate = Var2Str(objRecordSet("Result"))
        strLicenseExamDate = Var2Str(objRecordSet("LicenseExamDate"))
        strRegistrationDate = Var2Str(objRecordSet("RegistrationDate"))
    End If

    objRecordSet.Close
	Set objRecordSet = Nothing

End Function

Sub Main (objConnection)

    strUserID = Session("UserID")

    If HasGomerBroker(objConnection, Session("UserID")) Then
        strTemplate = "\public\gomer.tpl"
    Else
	    strTemplate = "\public\main.tpl"
    End If

    strHeader = "Take Examinations for Course Credit"

    strBodyContent = _
        "<section class=""KentTestContainerBody"">" & _
            "<div>" & _
                "<p class=""KentText"">" & strHeader & "</p>" & _
            "</div>" & _
        "</section><!-- /.KentTestContainerBody-->" & _
			
		"<section class=""collegeCoursesMainBody"">" & _
			"<article class=""textbooksBlock"">" & _
				"<div class=""textbooksBlockRight"">" & _
			
					"<p><button type=""button"" onclick=""history.back();"" onmouseover=""this.style.backgroundColor='#d85c3e';"" onmouseout=""this.style.backgroundColor='#ea6d4e';"" style=""display:inline-block;background-color:#ea6d4e;color:#ffffff;border:none;border-radius:50px;padding:8px 20px;margin:0px;min-width:0;max-width:none;width:auto;font-family:Arial,sans-serif;font-size:14px;font-weight:bold;text-transform:none;line-height:normal;cursor:pointer;"">&laquo; Back</button><br><br></p>" & _
					"<div class=""exam-notice"" style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;clear:both;max-width:none;margin:16px 0 24px;padding:16px 18px;border:1px solid #f0d9a8;border-left:4px solid #ba7517;border-radius:0;background:#fdf6e9;text-align:left;overflow:hidden;font-family:Arial,Helvetica,sans-serif;color:#1f2d3d;"">" & _
						"<h2 style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0 0 4px;padding:0;border:none;background:none;font-family:Arial,Helvetica,sans-serif;font-size:18px;font-weight:bold;line-height:1.3;color:#633806;text-transform:none;letter-spacing:normal;"">Before You Take a Final Exam</h2>" & _
						"<div style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0;padding:12px 0;border:none;border-bottom:1px solid #f0d9a8;background:none;"">" & _
							"<h3 style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0 0 6px;padding:0;border:none;background:none;font-family:Arial,Helvetica,sans-serif;font-size:15px;font-weight:bold;line-height:1.3;color:#1f2d3d;text-transform:none;letter-spacing:normal;"">1. Textbook Content</h3>" & _
							"<p style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:14px;line-height:1.5;color:#1f2d3d;"">Every course includes a PDF textbook containing 15 chapters. We recommend studying one chapter per day to stay on schedule. This allows additional time to review the material before your final exam becomes available on Day 18.</p>" & _
							"<p style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:8px 0 0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:14px;line-height:1.5;color:#1f2d3d;"">Printed textbooks are available for additional purchase - <a href=""" & g_strPublicURL & "/textbooks.asp"">View All Textbooks</a></p>" & _
						"</div>" & _
						"<div style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0;padding:12px 0;border:none;border-bottom:1px solid #f0d9a8;background:none;"">" & _
							"<h3 style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0 0 6px;padding:0;border:none;background:none;font-family:Arial,Helvetica,sans-serif;font-size:15px;font-weight:bold;line-height:1.3;color:#1f2d3d;text-transform:none;letter-spacing:normal;"">2. Exam Availability</h3>" & _
							"<p style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:14px;line-height:1.5;color:#1f2d3d;"">Each pre-license course follows its own consecutive 18-day schedule. Final exams become available in sequence:</p>" & _
							"<ul style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:6px 0 6px 22px;padding:0;list-style:disc outside;"">" & _
								"<li style=""display:list-item;list-style:disc outside;margin:0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:14px;line-height:1.6;color:#1f2d3d;""><strong style=""font-weight:bold;"">First Course:</strong> Day 18</li>" & _
								"<li style=""display:list-item;list-style:disc outside;margin:0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:14px;line-height:1.6;color:#1f2d3d;""><strong style=""font-weight:bold;"">Second Course:</strong> Day 36</li>" & _
								"<li style=""display:list-item;list-style:disc outside;margin:0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:14px;line-height:1.6;color:#1f2d3d;""><strong style=""font-weight:bold;"">Third Course:</strong> Day 54</li>" & _
							"</ul>" & _
							"<p style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:12px;line-height:1.5;color:#5b6b7c;"">*The 18-day waiting period for one course does not count toward the waiting period for another course.</p>" & _
						"</div>" & _
						"<div style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0;padding:12px 0 0;border:none;background:none;"">" & _
							"<h3 style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0 0 6px;padding:0;border:none;background:none;font-family:Arial,Helvetica,sans-serif;font-size:15px;font-weight:bold;line-height:1.3;color:#1f2d3d;text-transform:none;letter-spacing:normal;"">3. Study Tips</h3>" & _
							"<p style=""display:block;float:none;position:static;width:auto;height:auto;box-sizing:border-box;margin:0;padding:0;font-family:Arial,Helvetica,sans-serif;font-size:14px;line-height:1.5;color:#1f2d3d;"">Before taking each final exam, review the <strong style=""font-weight:bold;"">chapter summaries</strong> and <strong style=""font-weight:bold;"">glossary of terms</strong> included in your textbook. These resources reinforce important concepts, terminology, and principles covered throughout the course.</p>" & _
						"</div>" & _
					"</div>"

	intLicenseState = CheckLicenseExamDate(objConnection, strUserID, strTempLicenseExamDate, strRegistrationDate)

    If intLicenseState = 1 Or intLicenseState = 0 Then
        strBodyContent = strBodyContent & ShowOnlineExams(objConnection, strUserID, strTempLicenseExamDate, strRegistrationDate)
    Else
        strBodyContent = strBodyContent & "<div class=""KentRed""><p>Access is prohibited. If you require access to the DRE Equivalent college courses or the Continuing Education courses, please call Toll Free 1-877-635-9944.<br></p></div>"
    End If



    strBodyContent = strBodyContent & "<p class=""TheFontThomasUses""><a href=""Customer.asp?ContentID=24977d307d190a117dd5042c"">Print Course Certificates</a></p>"



    strBodyContent = strBodyContent & "</div><!-- /.textbooksBlockRight-->" & _
        "</article><!-- /.textbooksBlock-->" & _
    "</section><!-- /.collegeCoursesMainBody-->"

    CreatePublicPage objConnection, strTemplate, strBodyContent, strHeader

    objConnection.Close

End Sub

Global "Main (objConnection)", True
	
%>

<!-- #include file="Includes/end.asp" -->
