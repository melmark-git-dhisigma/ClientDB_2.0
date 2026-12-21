<%@ Control Language="C#" Inherits="System.Web.Mvc.ViewUserControl<ClientDB.Models.RegistrationModel>" %>
<style type="text/css">
    div.middleContainer table tr td {
        border-bottom: 1px solid #DDDDDD;
        border-right: 1px solid #DDDDDD;
        color: #525252;
        font-family: Arial,Helvetica,sans-serif;
        font-size: 11px !important;
        font-weight: bold;
        padding: 8px 1px;
    }
    .emergencyPersonalTable td {
        width: auto !important;
    }

        .emergencyPersonalTable td:first-child {
            width: 30px !important;
        }
    .emergencyPersonalTable td {
        white-space: nowrap;
    }
    .schoolEmergencyTable col:nth-child(2) {
        width: auto;
    }

    .schoolEmergencyTable col:nth-child(3) {
        width: 180px;
    }
    
</style>
<div style="width: 100%">
    <div>
        <table style="width:100%; table-layout:fixed;">
    <colgroup>
        <col style="width:180px;" />
        <col />
    </colgroup>
    <tr>

        <!-- Photo -->
        <td id="photoCell"
            style="width:240px;
           vertical-align:top;
           padding-right:15px;">
            <div>
        <img id="studentImage"
             src="data:image/gif;base64,<%= Model.ImageUrl %>"
             alt="No Image Uploaded"
             style="width:100%; height:auto; display:block;" />

        <div style="margin-top:8px; font-size:12px;">
            <strong>Date Taken:</strong> <%= Model.Photodate %>
        </div>
    </div>

        </td>

        <!-- Identification Details -->
        <td style="width:100%;
           vertical-align:top;">

            <table style="width:100%;">
            
            <tr>
                
                <td>Legal Name(Last, First, MI)</td>
                <td>
                    <%=Model.LastName%><%=Model.LastNameSuffix%>,
                    <%=Model.FirstName%>,
                    <%=Model.MiddleName%>
                </td>
                </tr>
                <tr>
                <td>Nick Name</td>
                <td><%=Model.NickName%></td>
            </tr>
            <tr>
                <td>Date of Birth </td>
                <td>
                    <%=Model.DateOfBirth%></td>
            </tr>
            <tr>
                <td>Date of Admission</td>
                <td>
                    <%=Model.AdmissinDate%>
                    </tr>
                <tr>
                    <td>Place of Birth</td>
                    <td>
                        <%=Model.PlaceOfBirth%></td>
                </tr>
                <tr>
                    <td>Citizenship
                    </td>
                    <td>
                        <%=Model.CitizenshipBirth%>
                    </td>
                </tr>
                </table>
            </td>
        </tr>
            </table>
            <table style="width:100%;">
                <tr>
                    <td>Race</td>
                    <td><%=Model.StrRace%></td>
                    <td>Primary Language</td>
                    <td><%=Model.PrimaryLanguage%></td>
                </tr>
                <tr>
                     <td>Height (in)</td>
                    <td><%=Model.Height%></td>
                <td>Gender</td>
                <%if (Model.Gender == "1")
                  { %>
                <td>Male</td>
                <%}
                  else if (Model.Gender == "2")
                  { %>
                <td>Female</td>
                <%} %>
            </tr>
            <tr>
                <td>Weight (lbs)</td>
                <td><%=Model.Weight%></td>
                <td>Legal Competency Status</td>
                <td><%=Model.LegalCompetencyStatus%></td>
            </tr>
                <tr>
                    <td>Hair Color</td>
                    <td><%=Model.HairColor%></td>
                    <td>Guardianship Status</td>
                    <td><%=Model.GuardianshipStatus%></td>
                </tr>
                <tr>
                    <td>Eye Color</td>
                    <td><%=Model.EyeColor%></td>
                    <td>Other State Agencies Involved With Student</td>
                    <td><%=Model.OtherStateAgenciesInvolvedWithStudent%></td>
                </tr>
                <tr>
                    <td>Distinguishing Marks</td>
                    <td><%=Model.DistigushingMarks%></td>
                    <td>Marital Status of Both Parents</td>
                    <td><%=Model.MaritalStatusofBothParents%></td>
                </tr>
            <tr>
                
                <td>Country of Birth</td>
                <td><%=Model.CountryBirth%></td>
                <td>State of Birth</td>
                <td>
                    <%=Model.StateBirth%></td>
            </tr>
            <tr>
                <td colspan="2">Case Manager Residential</td>
                <td colspan="2">
                    <%=Model.CaseManagerResidential%></td>
                </tr>
                <tr>
                <td colspan="2">Case Manager Educational</td>
                <td colspan="2"><%=Model.CaseManagerEducational%></td>
            </tr>
            <tr>
                <td colspan="2">Educational Surrogate:(If applicable):</td>
                <td colspan="2"><%=Model.EducationalSurrogate%></td>
            </tr>                      
            <tr>
                <td  colspan="2">Primary Nurse</td>
                <td colspan="2"><%=Model.PrimaryNurseMT%></td>
            </tr>
            <tr>
                <td colspan="2">Wellness Check Status</td>
                <td colspan="2"><%=Model.WellnessCheckStatusMT%></td>
            </tr>
            </table>

        <table style="width: 100%;">
            <tr>
                <td colspan="4" style="border-right: none; padding-top: 10px;">
                    <h4>Emergency Contacts – Personal</h4>
                </td>
            </tr>

            <%
                int slNo = 1;

                if (Model.EmergencyContactList != null && Model.EmergencyContactList.Any())
                {
                    foreach (var data in Model.EmergencyContactList)
                    {
            %>

            <tr>
                <td colspan="4" style="padding: 0; border-right: none;">

                    <table style="width:100%; border-collapse:collapse; table-layout:fixed;">
                        <colgroup>
                            <col style="width: 30px;" />
                            <col style="width: 60px;" />
                            <col style="width: 100px;" />
                            <col style="width: 60px;" />
                            <col style="width: 180px;" />
                            <col style="width: 85px;" />
                            <col style="width: 140px;" />
                        </colgroup>

                        <tr>
                            <td rowspan="4"
                                style="width: 30px; min-width: 30px; max-width: 30px; padding: 2px; text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">
                                <%= slNo %>
                            </td>

                            <td>Relation</td>
                            <td><%= data.Relation %></td>

                            <td>Full Name</td>
                            <td><%= data.Name %></td>

                            <td>Primary Language</td>
                            <td><%= data.PrimaryLanguage %></td>
                        </tr>

                        <tr>
                            <td rowspan="3" style="vertical-align: top;">Address
                            </td>

                            <td colspan="3" rowspan="3" style="vertical-align: top;">
                                <%= data.Address %>
                            </td>

                            <td>Home Phone</td>
                            <td><%= data.Phone %></td>
                        </tr>

                        <tr>
                            <td>Other Phone</td>
                            <td><%= data.OtherPhone %></td>
                        </tr>

                        <tr>
                            <td>Email</td>
                            <td><%= data.PrimaryEmail %></td>
                        </tr>

                    </table>

                </td>
            </tr>

            <%
                    slNo++;
                }
            }
            else
            {
            %>

            <tr>
                <td colspan="4" style="padding: 0; border-right: none;">

                    <table style="width: 100%; border-collapse: collapse; table-layout: fixed;">
                        <colgroup>
                            <col style="width: 30px;" />
                            <col style="width: 60px;" />
                            <col style="width: 100px;" />
                            <col style="width: 60px;" />
                            <col style="width: 180px;" />
                            <col style="width: 85px;" />
                            <col style="width: 140px;" />
                        </colgroup>

                        <tr>
                            <td rowspan="4"
                                style="width: 30px; min-width: 30px; max-width: 30px; padding: 2px; text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">
                                1
                            </td>

                            <td>Relation</td>
                            <td></td>

                            <td>Full Name</td>
                            <td></td>

                            <td>Primary Language</td>
                            <td></td>
                        </tr>

                        <tr>
                            <td rowspan="3" style="vertical-align: top;">Address
                            </td>

                            <td colspan="3" rowspan="3"></td>

                            <td>Home Phone</td>
                            <td></td>
                        </tr>

                        <tr>
                            <td>Other Phone</td>
                            <td></td>
                        </tr>

                        <tr>
                            <td>Email</td>
                            <td></td>
                        </tr>

                    </table>

                </td>
            </tr>

            <%
                }
            %>
        </table>
        <table>
            <tr>
                <td style="border-right: none; padding-top: 10px;" colspan="4">
                    <h4>Emergency Contacts - School</h4>
                </td>
            </tr>
            
            <tr>
                <td colspan ="4">

                   <table class="schoolEmergencyTable" style="width:100%; border-collapse:collapse; table-layout:fixed;">
                        <colgroup>
                            <col style="width: 30px;" />
                            <col />
                            <col style="width: 180px;" />
                        </colgroup>

                        <tr>
                            <th style="text-align: center; border-right: 1px solid #fff; border-bottom: 1px solid #fff; height:30px; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">#</th>
                            <th style="text-align: center; border-right: 1px solid #fff; height:30px; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">Full Name, Title</th>
                            <th style="text-align: center; border-right: 1px solid #fff; height:30px; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">Phone</th>
                        </tr>

                        <tr>
                            <td style="text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">1</td>
                            <td>
                                <%=Model.EmergencyContactFirstName1%>
                                <%=Model.EmergencyContactLastName1%>,
                                <%=Model.EmergencyContactTitle1%>
                            </td>
                            <td><%=Model.EmergencyContactPhone1%></td>
                        </tr>

                        <tr>
                            <td style="text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">2</td>
                            <td>
                                <%=Model.EmergencyContactFirstName2%>
                                <%=Model.EmergencyContactLastName2%>,
                                <%=Model.EmergencyContactTitle2%>
                            </td>
                            <td><%=Model.EmergencyContactPhone2%></td>
                        </tr>

                        <tr>
                            <td style="text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">3</td>
                            <td>
                                <%=Model.EmergencyContactFirstName3%>
                                <%=Model.EmergencyContactLastName3%>,
                                <%=Model.EmergencyContactTitle3%>
                            </td>
                            <td><%=Model.EmergencyContactPhone3%></td>
                        </tr>

                        <tr>
                            <td style="text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">4</td>
                            <td>
                                <%=Model.EmergencyContactFirstName4%>
                                <%=Model.EmergencyContactLastName4%>,
                                <%=Model.EmergencyContactTitle4%>
                            </td>
                            <td><%=Model.EmergencyContactPhone4%></td>
                        </tr>

                        <tr>
                            <td style="text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff;">5</td>
                            <td>
                                <%=Model.EmergencyContactFirstName5%>
                                <%=Model.EmergencyContactLastName5%>,
                                <%=Model.EmergencyContactTitle5%>
                            </td>
                            <td><%=Model.EmergencyContactPhone5%></td>
                        </tr>

                    </table>
                    </td>
            </tr>
            </table>
       <%--<table style="width:100%; border-collapse:collapse; table-layout:fixed;">

    <colgroup>
        <col style="width:75px;" />
        <col style="width:160px;" />
        <col />
        <col style="width:140px;" />
        <col style="width:180px;" />
    </colgroup>--%>
        <table>
    <tr>
        <td style="border-right: none; padding-top: 10px;" colspan="5">
            <h4>Medical and Insurance</h4>
        </td>
    </tr>
    
    <tr>
        <td colspan="5" style="padding:0; border-right:none;">
        <table class="medicalAndInsurance" style="width:100%; border-collapse:collapse; table-layout:fixed;">
     <colgroup>
         <col style="width:50px;" />
         <col style="width:60px;" />
         <col style="width:150px;" />
         <col style="width:60px;" />
         <col style="width:150px;" />
     </colgroup>
    <!-- Primary Physician -->
    <tr>
        <td rowspan="2"
            style="background:#333;color:#fff;font-weight:bold;text-align:center;vertical-align:middle;">
            Primary<br />Physician
        </td>

        <td>Full Name</td>
        <td><%=Model.PCPNameMT%></td>

        <td>Office Phone</td>
        <td><%=Model.PCPPhoneMT%></td>
    </tr>

    <tr>
        <td>Address</td>
        <td colspan="3"><%=Model.PCPAddressMT%></td>
    </tr>

    <tr>
        <td colspan="5" style="border:none;height:20px;"></td>
    </tr>

    <!-- Insurance -->

    <% foreach (var Ins in Model.InsuranceList) { %>

    <tr style="border-top: 1px solid #DDDDDD">
        <td rowspan="2"
            style="background:#333;color:#fff;font-weight:bold;text-align:center;vertical-align:middle;">
            Insurance
        </td>

        <td>Insurance Type</td>
        <td><%=Ins.InsuranceType%></td>

        <td>Policy Number</td>
        <td><%=Ins.PolicyNumber%></td>
    </tr>

    <tr>
        <td>Policy Holder</td>
        <td><%=Ins.PolicyHolder%></td>

        <td></td>
        <td></td>
    </tr>

    <% } %>
            </table>
            </td>
        </tr>
</table>
        <table>
            <tr>
                <td>Date Of Last Physical Exam</td>
                <td colspan ="3"><%=Model.DateOfLastPhysicalExam%></td>
            </tr>
            
            <tr>
                <td class="auto-style1">Medical Conditions/Diagnosis</td>
                <td colspan="3" class="auto-style1"><%=Model.MedicalConditionOrDiagnosis%></td>
            </tr>
            
            <tr>
                <td>Allergies</td>
                <td colspan="3"><%=Model.Allergies%></td>
            </tr>
            
            <tr>
                <td>Current Medications</td>
                <td colspan="3"><%=Model.CurrentMedications%></td>
            </tr>
            
            <tr>
                <td>Self Preservation Ability</td>
                <td colspan="3"><%=Model.SelfPreservationAbilityGT%></td>
            </tr>
            
            <tr>
                <td>Significant Behavior Characteristics</td>
                <td colspan="3"><%=Model.SignificantBehavioralCharacteristicsGT%></td>
            </tr>
            
            <tr>
                <td rowspan="3">Relevent Capabilities,Limitations,and Preferences</td>
                <td colspan="3"><b>Capabilities</b><br>
                    <%=Model.CapabilitiesGT%></td>
            </tr>
            <tr>
                <td colspan="3"><b>Limitations</b><br>
                    <%=Model.LimitationsGT%></td>
            </tr>
            <tr>
                <td colspan="3"><b>Preferences</b><br>
                    <%=Model.PreferencesGT%></td>
            </tr>
            </table>
        <table>
            
            <tr>
                <td style="border-right: none; padding-top: 10px;" colspan="4">
                    <h4>Referral/IEP Information</h4>
                </td>
            </tr>

            <tr>
                <td style="text-align: center; vertical-align: middle; font-weight: bold; background: #333; color: #fff; width: 35px;">
                    Liaison
                </td>
                <td><%=Model.ReferralIEPFullName%>, <%=Model.ReferralIEPTitle%></td>
                <td>Phone</td>
                <td><%=Model.ReferralIEPPhone%>
                     <% if (!string.IsNullOrEmpty(Model.ReferralIEPExtension))
                         { %> x <%=Model.ReferralIEPExtension%><% } %>
                </td>
                </tr>
            <tr>
                <td colspan="4"></td>
            </tr>
            <tr>
                <td>Referring Agency</td>
                <td colspan="3"><%=Model.ReferralIEPReferringAgency%></td>
            </tr>
            <tr>
                <td>Source Of Tuition</td>
                <td colspan="3"><%=Model.ReferralIEPSourceofTuition%></td>
            </tr>
                </table>
        
        <table>
            <tr>
                <td  style="border-right: none; padding-top: 10px;" colspan="4">
                    <h4>Education History</h4>
                </td>
            </tr>
            
            <tr>
                <td class="auto-style5">Date Initially Eligible for Special Education</td>
                <td colspan="3" class="auto-style6">
                    <%=Model.DateInitiallyEligibleforSpecialEducation%></td>
                </tr>
                    <tr>

                <td class="auto-style7">Date of Most Recent Special Education Evaluations</td>
                <td colspan="3" class="nobdr">
                    <%=Model.DateofMostRecentSpecialEducationEvaluations%></td>
            </tr>
            <tr>
                <td>Date of Next Scheduled 3-Year Evaluation</td>
                <td colspan="3">
                    <%=Model.DateofNextScheduled3YearEvaluation%></td>
                </tr>
                    <tr>
                <td>Current IEP Start Date</td>
                <td colspan="3" class="nobdr">
                    <%=Model.CurrentIEPStartDate%></td>
            </tr>
            <tr>
                <td>Current IEP Expiration Date</td>
                <td colspan="3">
                    <%=Model.CurrentIEPExpirationDate%></td>
            </tr>
                </table>
        <table>
            <tr>
                <td style="border-right: none; padding-top: 10px;" colspan="4">
                    <h4>Schools Attended</h4>
                </td>
            </tr>

            <tr>
                <td style="font-weight:bold">Name</td>
                <td style="font-weight:bold">Address</td>
                <td style="font-weight:bold">Dates Attended</td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <%=Model.SchoolName1%></td>
                <td>
                    <%= string.Join(", ",
        new[]
        {
            Model.SchoolAttendedAddress11,
            Model.SchoolAttendedAddress21,
            Model.SchoolAttendedCity1,
            Model.SchoolAttendedState1
        }.Where(s => !string.IsNullOrWhiteSpace(s)))
    %>
                </td>
                <td>From: &nbsp<%=Model.DateFrom1%>&nbsp To:&nbsp<%=Model.DateTo1%> </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <%=Model.SchoolName1%></td>
                <td>
                    <%= string.Join(", ",
    new[]
        {
            Model.SchoolAttendedAddress12,
            Model.SchoolAttendedAddress22,
            Model.SchoolAttendedCity2,
            Model.SchoolAttendedState2
        }.Where(s => !string.IsNullOrWhiteSpace(s)))
    %>
                </td>
                <td>From: &nbsp<%=Model.DateFrom2%>&nbsp To:&nbsp<%=Model.DateTo2%> </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <%=Model.SchoolName1%></td>
                <td>
                    <%= string.Join(", ",
        new[]
        {
            Model.SchoolAttendedAddress13,
            Model.SchoolAttendedAddress23,
            Model.SchoolAttendedCity3,
            Model.SchoolAttendedState3
        }.Where(s => !string.IsNullOrWhiteSpace(s)))
    %>
                </td>
                <td>From: &nbsp<%=Model.DateFrom3%>&nbsp To:&nbsp<%=Model.DateTo3%> </td>
            </tr>

        </table>
        <table>
            <tr>
                <td class="auto-style9" style="border-right: none; padding-top: 10px;" colspan="4">
                    <h4>Discharge Information</h4>
                </td>
            </tr>

            <tr>
                <td>Discharge Date</td>
                <td colspan="3"><%=Model.DischargeDate%></td>
                </tr>
            <tr>                
                <td>Location After Discharge</td>
                <td colspan="3"><%=Model.LocationAfterDischarge%></td>
            </tr>
            <tr>
                <td>Melmark New England&#39;s Follow Up Responsibilities</td>
                <td  colspan="3"><%=Model.MelmarkNewEnglandsFollowUpResponsibilities%></td>
            </tr>

            </table>

    </div>
</div>

<script>loadClientStaticDetails();</script>