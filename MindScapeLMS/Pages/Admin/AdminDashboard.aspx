<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="MindScapeLMS.Pages.Admin.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Quick Actions Section */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-top: 32px;
        }

        .quick-action-btn {
            background: #FFFFFF;
            border: 2px solid #E5E5E5;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            color: #2D2D2D;
            font-weight: 500;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04);
        }

        .quick-action-btn:hover {
            border-color: #7353E5;
            background: #EAE7FF;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(115, 83, 229, 0.15);
        }

        /* Welcome Section */
        .welcome-section {
            background: linear-gradient(135deg, #EAE7FF 0%, #F7F7F7 100%);
            padding: 28px;
            border-radius: 16px;
            margin-bottom: 32px;
            border-left: 4px solid #7353E5;
        }

        .welcome-section h2 {
            margin: 0 0 8px 0;
            color: #7353E5;
            font-size: 28px;
        }

        .welcome-section p {
            color: #6B6B6B;
            font-size: 15px;
            margin: 0;
        }

        /* Stats Grid Enhancement */
        .dashboard-stats {
            animation: fadeInUp 0.6s ease;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Recent Activity Section */
        .recent-activity {
            background: #FFFFFF;
            border-radius: 16px;
            padding: 24px;
            margin-top: 32px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
        }

        .recent-activity h3 {
            font-family: 'Poppins', sans-serif;
            font-size: 20px;
            font-weight: 600;
            color: #2D2D2D;
            margin-bottom: 20px;
        }

        .activity-item {
            padding: 12px 0;
            border-bottom: 1px solid #E5E5E5;
            color: #6B6B6B;
            font-size: 14px;
        }

        .activity-item:last-child {
            border-bottom: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Welcome Section -->
    <div class="welcome-section">
        <h2>👋 Welcome Back!</h2>
        <p>Here's what's happening with MindScape today</p>
    </div>

    <!-- Dashboard Statistics -->
    <div class="dashboard-stats">
        <div class="stat-card users">
            <h3>Total Users</h3>
            <div class="stat-value">
                <asp:Label ID="lblTotalUsers" runat="server" Text="0" />
            </div>
        </div>
        
        <div class="stat-card modules">
            <h3>Total Modules</h3>
            <div class="stat-value">
                <asp:Label ID="lblTotalModules" runat="server" Text="0" />
            </div>
        </div>
        
        <div class="stat-card quizzes">
            <h3>Total Quizzes</h3>
            <div class="stat-value">
                <asp:Label ID="lblTotalQuizzes" runat="server" Text="0" />
            </div>
        </div>
        
        <div class="stat-card">
            <h3>Active Learners</h3>
            <div class="stat-value">
                <asp:Label ID="lblActiveLearners" runat="server" Text="0" />
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <h2>Quick Actions</h2>
    <div class="quick-actions">
        <asp:Button ID="btnManageUsers" Text="👥 Manage Users" OnClick="btnManageUsers_Click" CssClass="quick-action-btn" runat="server" />
        <asp:Button ID="btnManageModules" Text="📚 Manage Modules" OnClick="btnManageModules_Click" CssClass="quick-action-btn" runat="server" />
        <asp:Button ID="btnManageQuizzes" Text="📝 Manage Quizzes" OnClick="btnManageQuizzes_Click" CssClass="quick-action-btn" runat="server" />
        <asp:Button ID="btnManageResources" Text="📂 Manage Resources" OnClick="btnManageResources_Click" CssClass="quick-action-btn" runat="server" />
    </div>

    <!-- Recent Activity (Optional - you can populate this from code-behind) -->
    <div class="recent-activity">
        <h3>📊 Recent Activity</h3>
        <div class="activity-item">System is running smoothly</div>
        <div class="activity-item">All modules are up to date</div>
        <div class="activity-item">No pending reviews</div>
    </div>
</asp:Content>