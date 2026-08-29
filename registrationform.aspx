<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="registrationform.aspx.cs"
    Inherits="PRACTICAL_4_registration_form.registrationform" %>

<!DOCTYPE html>
<html>
<head runat="server">

    <title>Online Event Registration</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
        }

        .box {
            width: 650px;
            margin: 30px auto;
            padding: 20px;
            background: white;
            border: 2px solid #333;
            border-radius: 8px;
        }

        h1 {
            text-align: center;
        }

        table {
            width: 100%;
        }

        td {
            padding: 7px;
        }

        .lbl {
            font-weight: bold;
            width: 180px;
        }

        .input {
            width: 100%;
            padding: 7px;
            box-sizing: border-box;
        }

        .error {
            color: red;
            font-size: 13px;
        }

        .center {
            text-align: center;
        }

        .btn {
            padding: 10px 25px;
            margin: 8px;
            border: none;
            border-radius: 5px;
            background: #333;
            color: white;
            cursor: pointer;
        }

        .btn:hover {
            background: #555;
        }

        .success {
            display: block;
            text-align: center;
            color: green;
            font-weight: bold;
            margin: 10px;
        }

        .banner {
            text-align: center;
            margin-top: 20px;
        }
    </style>

</head>

<body>

<form id="form1" runat="server">

<div class="box">

    <h1>Online Event Registration Form</h1>

    <table>

        <!-- Name -->
        <tr>
            <td class="lbl">Participant Name</td>
            <td>
                <asp:TextBox ID="name"
                    runat="server"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="name"
                    ErrorMessage="Name is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>
            </td>
        </tr>

        <!-- Enrollment -->
        <tr>
            <td class="lbl">Enrollment No.</td>
            <td>
                <asp:TextBox ID="enroll"
                    runat="server"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="enroll"
                    ErrorMessage="Enrollment No. is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>
            </td>
        </tr>

        <!-- GR -->
        <tr>
            <td class="lbl">GR No.</td>
            <td>
                <asp:TextBox ID="gr"
                    runat="server"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="gr"
                    ErrorMessage="GR No. is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>
            </td>
        </tr>

        <!-- Age -->
        <tr>
            <td class="lbl">Age</td>
            <td>

                <asp:TextBox ID="age"
                    runat="server"
                    TextMode="Number"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="age"
                    ErrorMessage="Age is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>

                <asp:RangeValidator
                    runat="server"
                    ControlToValidate="age"
                    MinimumValue="18"
                    MaximumValue="100"
                    Type="Integer"
                    ErrorMessage="Age must be 18-100"
                    CssClass="error">
                </asp:RangeValidator>

            </td>
        </tr>

        <!-- Email -->
        <tr>
            <td class="lbl">Email</td>
            <td>

                <asp:TextBox ID="email"
                    runat="server"
                    TextMode="Email"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="email"
                    ErrorMessage="Email is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>

            </td>
        </tr>

        <!-- Phone -->
        <tr>
            <td class="lbl">Phone Number</td>
            <td>

                <asp:TextBox ID="phone"
                    runat="server"
                    MaxLength="10"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="phone"
                    ErrorMessage="Phone is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator
                    runat="server"
                    ControlToValidate="phone"
                    ValidationExpression="^[0-9]{10}$"
                    ErrorMessage="Enter valid 10 digit number"
                    CssClass="error">
                </asp:RegularExpressionValidator>

            </td>
        </tr>

        <!-- Gender -->
        <tr>
            <td class="lbl">Gender</td>
            <td>

                <asp:RadioButton
                    ID="male"
                    runat="server"
                    GroupName="gender"
                    Text="Male" />

                <asp:RadioButton
                    ID="female"
                    runat="server"
                    GroupName="gender"
                    Text="Female" />

                <asp:RadioButton
                    ID="other"
                    runat="server"
                    GroupName="gender"
                    Text="Other" />

            </td>
        </tr>

        <!-- Branch -->
        <tr>
            <td class="lbl">Branch</td>
            <td>

                <asp:DropDownList
                    ID="branch"
                    runat="server"
                    CssClass="input">

                    <asp:ListItem
                        Text="Select Branch"
                        Value="0" />

                    <asp:ListItem>
                        Computer Engineering
                    </asp:ListItem>

                    <asp:ListItem>
                        Information Technology
                    </asp:ListItem>

                    <asp:ListItem>
                        Mechanical Engineering
                    </asp:ListItem>

                    <asp:ListItem>
                        Civil Engineering
                    </asp:ListItem>

                    <asp:ListItem>
                        Electrical Engineering
                    </asp:ListItem>

                </asp:DropDownList>

            </td>
        </tr>

        <!-- Event -->
        <tr>
            <td class="lbl">Event Type</td>
            <td>

                <asp:RadioButton
                    ID="paper"
                    runat="server"
                    GroupName="event"
                    Text="Paper Presentation" />

                <br />

                <asp:RadioButton
                    ID="poster"
                    runat="server"
                    GroupName="event"
                    Text="Poster Presentation" />

                <br />

                <asp:RadioButton
                    ID="coding"
                    runat="server"
                    GroupName="event"
                    Text="Coding Competition" />

                <br />

                <asp:RadioButton
                    ID="quiz"
                    runat="server"
                    GroupName="event"
                    Text="Quiz Competition" />

            </td>
        </tr>

        <!-- Mode -->
        <tr>
            <td class="lbl">Participation Mode</td>
            <td>

                <asp:RadioButton
                    ID="online"
                    runat="server"
                    GroupName="mode"
                    Text="Online" />

                <asp:RadioButton
                    ID="offline"
                    runat="server"
                    GroupName="mode"
                    Text="Offline" />

            </td>
        </tr>

        <!-- Date -->
        <tr>
            <td class="lbl">Event Date</td>
            <td>

                <asp:TextBox
                    ID="date"
                    runat="server"
                    TextMode="Date"
                    CssClass="input">
                </asp:TextBox>

            </td>
        </tr>

        <!-- College -->
        <tr>
            <td class="lbl">College Name</td>
            <td>

                <asp:TextBox
                    ID="college"
                    runat="server"
                    CssClass="input">
                </asp:TextBox>

            </td>
        </tr>

        <!-- Password -->
        <tr>
            <td class="lbl">Password</td>
            <td>

                <asp:TextBox
                    ID="pass"
                    runat="server"
                    TextMode="Password"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="pass"
                    ErrorMessage="Password is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator
                    runat="server"
                    ControlToValidate="pass"
                    ValidationExpression="^.{6,}$"
                    ErrorMessage="Minimum 6 characters"
                    CssClass="error">
                </asp:RegularExpressionValidator>

            </td>
        </tr>

        <!-- Confirm Password -->
        <tr>
            <td class="lbl">Confirm Password</td>
            <td>

                <asp:TextBox
                    ID="cpass"
                    runat="server"
                    TextMode="Password"
                    CssClass="input">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    runat="server"
                    ControlToValidate="cpass"
                    ErrorMessage="Confirm password is required"
                    CssClass="error">
                </asp:RequiredFieldValidator>

                <asp:CompareValidator
                    runat="server"
                    ControlToValidate="cpass"
                    ControlToCompare="pass"
                    ErrorMessage="Passwords do not match"
                    CssClass="error">
                </asp:CompareValidator>

            </td>
        </tr>

        <!-- Comments -->
        <tr>
            <td class="lbl">Comments</td>
            <td>

                <asp:TextBox
                    ID="comments"
                    runat="server"
                    TextMode="MultiLine"
                    Rows="3"
                    CssClass="input">
                </asp:TextBox>

            </td>
        </tr>

    </table>

    <!-- Buttons -->

    <div class="center">

        <asp:Button
            ID="register"
            runat="server"
            Text="Register"
            CssClass="btn"
            OnClick="register_Click" />

        <asp:Button
            ID="reset"
            runat="server"
            Text="Reset"
            CssClass="btn"
            CausesValidation="false"
            OnClick="reset_Click" />

    </div>

    <asp:Label
        ID="message"
        runat="server"
        CssClass="success">
    </asp:Label>

    <!-- Image -->

    <div class="banner">

        <h3>Event Banner</h3>

        <asp:Image
            ID="banner"
            runat="server"
            ImageUrl="~/image/1776501170445.png"
            Width="500px"
            Height="250px" />

        <p><b>Annual Tech Event 2026</b></p>

    </div>

</div>

</form>

</body>
</html>