<%@ Page Title="Access Denied" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AccessDenied.aspx.cs" Inherits="ShahzadChakkiApp.AccessDenied" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card wfm-card mx-auto" style="max-width: 560px;">
        <div class="card-body p-5 text-center">
            <div class="display-4 text-danger mb-3">&#9888;</div>
            <h1 class="h4">Access Denied</h1>
            <p class="text-muted">You do not have permission to open this page.
                Only a Super Admin can access configuration and user administration.</p>
            <a href="<%: ResolveUrl("~/Dashboard.aspx") %>" class="btn btn-wfm">Back to Dashboard</a>
        </div>
    </div>
</asp:Content>
