<%@ Page Title="Explore Resources" 
    Language="C#" 
    MasterPageFile="~/Pages/Learner/Learner.Master" 
    AutoEventWireup="true" 
    CodeBehind="ExploreResources.aspx.cs" 
    Inherits="MindScapeLMS.Pages.Learner.ExploreResources" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .resource-card {
            border: 1px solid #ccc;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 8px;
        }

        .resource-title {
            font-weight: bold;
            font-size: 16px;
        }

        .resource-type {
            font-style: italic;
            color: gray;
        }

        .resource-actions a {
            margin-right: 10px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Explore Resources</h2>

    <asp:Repeater ID="rptResources" runat="server">
        <ItemTemplate>
            <div class="resource-card">
                <div class="resource-title"><%# Eval("Title") %></div>
                <div class="resource-type"><%# Eval("Type") %></div>
                <div class="resource-description"><%# Eval("Description") %></div>
                <div class="resource-actions">
                    <a href='<%# Eval("URL") %>' target="_blank" class="btn btn-primary">View / Download</a>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Content>
