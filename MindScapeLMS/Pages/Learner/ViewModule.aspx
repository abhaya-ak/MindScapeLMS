<%@ Page Title="View Module"
    Language="C#" 
    MasterPageFile="~/Pages/Learner/Learner.Master"
    AutoEventWireup="true" 
    CodeBehind="ViewModule.aspx.cs" 
    Inherits="MindScapeLMS.Pages.Learner.ViewModule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ===== View Module Page Clean Layout ===== */
        h2 {
            color: #4a2abf;
            font-weight: 600;
            margin-bottom: 15px;
        }

        p {
            font-size: 15px;
            color: #555;
            margin-bottom: 25px;
            line-height: 1.6;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 5; /* limit description to 5 lines */
            -webkit-box-orient: vertical;
        }

        #moduleFrame {
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: box-shadow 0.2s, transform 0.2s;
        }

        #moduleFrame:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
        }

        /* Optional: responsive container */
        .module-container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="module-container">
        <h2><asp:Label ID="lblTitle" runat="server"></asp:Label></h2>

        <p title='<%# lblDescription.Text %>'>
            <asp:Label ID="lblDescription" runat="server"></asp:Label>
        </p>

        <iframe id="moduleFrame" runat="server" width="100%" height="600px"></iframe>
    </div>

</asp:Content>
