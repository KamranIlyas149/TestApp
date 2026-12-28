<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="ShahzadChakkiApp.ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="wfm-page-title mb-3">Change Password</h1>

    <asp:Panel ID="pnlDefaultNote" runat="server" Visible="false" CssClass="alert alert-danger" data-field="DefaultPasswordNote">
        You are using the <strong>default password</strong>. Please choose a new password now.
    </asp:Panel>

    <asp:Panel ID="pnlForm" runat="server" CssClass="card wfm-card" Style="max-width: 520px;" DefaultButton="btnChange">
        <div class="card-body p-4">
            <asp:ValidationSummary ID="valSummary" runat="server" CssClass="alert alert-warning" ValidationGroup="Pwd" />

            <div class="mb-3">
                <label class="form-label" for="<%= txtCurrent.ClientID %>">Current Password</label>
                <asp:TextBox ID="txtCurrent" runat="server" TextMode="Password" CssClass="form-control" MaxLength="128" autocomplete="current-password" />
                <asp:RequiredFieldValidator ID="rfvCurrent" runat="server" ControlToValidate="txtCurrent" ValidationGroup="Pwd"
                    ErrorMessage="Current password is required." Text="Required." Display="Dynamic" CssClass="field-error" />
            </div>
            <div class="mb-3">
                <label class="form-label" for="<%= txtNew.ClientID %>">New Password</label>
                <asp:TextBox ID="txtNew" runat="server" TextMode="Password" CssClass="form-control" MaxLength="128" autocomplete="new-password" />
                <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNew" ValidationGroup="Pwd"
                    ErrorMessage="New password is required." Text="Required." Display="Dynamic" CssClass="field-error" />
                <div class="form-text">At least 8 characters, with at least one letter and one digit.</div>
            </div>
            <div class="mb-4">
                <label class="form-label" for="<%= txtConfirm.ClientID %>">Confirm New Password</label>
                <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" CssClass="form-control" MaxLength="128" autocomplete="new-password" />
                <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtNew" ValidationGroup="Pwd"
                    ErrorMessage="New password and confirmation do not match." Text="Does not match." Display="Dynamic" CssClass="field-error" />
            </div>
            <asp:Button ID="btnChange" runat="server" Text="Change Password" CssClass="btn btn-wfm px-4" ValidationGroup="Pwd" OnClick="btnChange_Click" />
            <p class="small text-muted mt-3 mb-0">After changing, you stay logged in here; any other open sessions of your account are logged out.</p>
        </div>
    </asp:Panel>
</asp:Content>
