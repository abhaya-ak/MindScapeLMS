<%@ Page Title="My Modules" 
    Language="C#" 
    MasterPageFile="~/Pages/Learner/Learner.Master" 
    AutoEventWireup="true" 
    CodeBehind="MyModule.aspx.cs" 
    Inherits="MindScapeLMS.Pages.Learner.MyModule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ===== My Modules Clean Layout ===== */
        h2 {
            color: #4a2abf;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .modules-wrapper {
            display: flex;
            flex-direction: column;
            gap: 15px;
            align-items: center; /* center the cards */
        }

        .module-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 15px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            transition: transform 0.2s, box-shadow 0.2s;
            width: 100%;
            max-width: 600px; /* maximum width */
        }

        .module-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
        }

        .module-card h3 {
            margin: 0 0 8px 0;
            font-size: 18px;
            font-weight: 600;
            color: #2c1365;
        }

        .module-card p {
            margin: 0 0 12px 0;
            font-size: 14px;
            color: #555;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 3; /* limit to 3 lines */
            -webkit-box-orient: vertical;
        }

        .module-card a {
            display: inline-block;
            text-decoration: none;
            color: #fff;
            background: #6A0DAD;
            padding: 8px 18px;
            border-radius: 6px;
            font-size: 14px;
            transition: background 0.2s;
        }

        .module-card a:hover {
            background: #5809a0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>My Modules</h2>

    <div class="modules-wrapper">
        <asp:Repeater ID="rptMyModules" runat="server">
            <ItemTemplate>
                <div class="module-card">
                    <h3><%# Eval("Title") %></h3>
                    <p title='<%# Eval("Description") %>'><%# Eval("Description") %></p>
                    <asp:HyperLink runat="server" 
                        NavigateUrl='<%# "~/Pages/Learner/ViewModule.aspx?umid=" + Eval("UserModuleID") %>'
                        Text="Open Module" />
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
