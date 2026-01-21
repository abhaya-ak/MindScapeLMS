<%@ Page Title="Explore Modules - MindScape" Language="C#" MasterPageFile="~/Pages/Public/Public.Master" AutoEventWireup="true" CodeBehind="ExploreVisitorModules.aspx.cs" Inherits="MindScapeLMS.Pages.Public.ExploreVisitorModules" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        .explore-modules {
            font-family: 'Inter', sans-serif;
            background: #FAFAFA;
        }

                .page-header {
            background: linear-gradient(180deg, #F8F9FF 0%, #FFFFFF 100%);
            padding: 120px 24px 80px;
            position: relative;
            overflow: hidden;
            text-align: center;
        }

        .page-header::before {
                content: "";
    position: absolute;
    width: 500px;
    height: 500px;
    background: rgba(123, 97, 255, 0.25); /* SOLID & VISIBLE */
    border-radius: 50%;
    top: -150px;
    left: -150px;
    z-index: 0;
    animation: floatOne 12s ease-in-out infinite;
        }

        .page-header::after {
            content: "";
    position: absolute;
    width: 320px;
    height: 320px;
    background: rgba(168, 85, 247, 0.25);
    border-radius: 50%;
    bottom: -120px;
    right: -120px;
    z-index: 0;
    animation: floatTwo 9s ease-in-out infinite;
}

                /* Floating animations */
        @keyframes floatOne {
    0%   { transform: translate(0, 0); }
    50%  { transform: translate(40px, 30px); }
    100% { transform: translate(0, 0); }
}

@keyframes floatTwo {
    0%   { transform: translate(0, 0); }
    50%  { transform: translate(-30px, -40px); }
    100% { transform: translate(0, 0); }
}
        
        .header-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .page-badge {
            display: inline-block;
            background: #F3F0FF;
            color: #7C5DFA;
            padding: 8px 20px;
            border-radius: 50px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 20px;
        }
        
        .page-title {
            font-size: 48px;
            font-weight: 800;
            color: #1A1A1A;
            margin-bottom: 16px;
        }
        
        .page-subtitle {
            font-size: 18px;
            color: #525252;
            line-height: 1.6;
        }
        
        .modules-section {
            padding: 60px 24px;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .modules-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 60px;
        }
        
        .module-card {
            background: white;
            border: 1px solid #E5E5E5;
            border-radius: 16px;
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        .module-card:hover {
            border-color: #7C5DFA;
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(124, 93, 250, 0.1);
        }
        
        .module-thumbnail {
            height: 180px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 48px;
            position: relative;
            overflow: hidden;
        }
        
        .thumbnail-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }
        
        .module-card:hover .thumbnail-img {
            transform: scale(1.05);
        }
        
        .thumbnail-fallback {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            color: white;
            font-size: 48px;
        }
        
        .module-content {
            padding: 24px;
        }
        
        .module-category {
            display: inline-block;
            background: #F3F0FF;
            color: #7C5DFA;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 12px;
        }
        
        .module-title {
            font-size: 20px;
            font-weight: 700;
            color: #1A1A1A;
            margin-bottom: 12px;
            line-height: 1.4;
        }
        
        .module-description {
            font-size: 14px;
            color: #525252;
            line-height: 1.5;
            margin-bottom: 20px;
            min-height: 42px;
        }
        
        .module-meta {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            padding-bottom: 16px;
            border-bottom: 1px solid #F0F0F0;
        }
        
        .meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
            color: #737373;
        }
        
        .btn-enroll {
            display: block;
            width: 100%;
            background: #7C5DFA;
            color: white;
            text-align: center;
            padding: 12px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.3s ease;
        }
        
        .btn-enroll:hover {
            background: #6445E0;
        }
        
        .no-modules {
            text-align: center;
            padding: 60px;
            grid-column: 1 / -1;
        }
        
        .no-modules-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.3;
        }
        
        .no-modules h3 {
            font-size: 24px;
            color: #1A1A1A;
            margin-bottom: 10px;
        }
        
        .no-modules p {
            color: #737373;
            margin-bottom: 20px;
        }
        
        .cta-section {
            background: linear-gradient(135deg, #7C5DFA 0%, #5B3DCB 100%);
            border-radius: 20px;
            padding: 48px;
            text-align: center;
            color: white;
        }
        
        .cta-title {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 16px;
        }
        
        .cta-text {
            font-size: 18px;
            opacity: 0.9;
            margin-bottom: 24px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .btn-cta {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: white;
            color: #7C5DFA;
            padding: 14px 32px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s ease;
        }
        
        .btn-cta:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
        }
        
        @media (max-width: 768px) {
            .page-header {
                padding: 60px 20px 40px;
            }
            
            .page-title {
                font-size: 36px;
            }
            
            .modules-grid {
                grid-template-columns: 1fr;
            }
            
            .cta-section {
                padding: 32px 20px;
            }
            
            .cta-title {
                font-size: 24px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Page Header -->
    <section class="page-header">
        <div class="header-container">
            <div class="page-badge">Explore Modules</div>
            <h1 class="page-title">Discover Emotional Intelligence Modules</h1>
            <p class="page-subtitle">Browse our collection of EQ learning modules. Preview content and enroll to start your journey.</p>
        </div>
    </section>

    <!-- Modules Grid -->
    <section class="modules-section">
        <!-- Using Repeater for modules -->
        <asp:Repeater ID="rptModules" runat="server" OnItemDataBound="rptModules_ItemDataBound">
            <HeaderTemplate>
                <div class="modules-grid">
            </HeaderTemplate>
            
            <ItemTemplate>
                <div class="module-card">
                    <div class="module-thumbnail">
                        <asp:Image ID="imgThumbnail" runat="server" CssClass="thumbnail-img" 
                            AlternateText="Module Thumbnail" />
                        <div class="thumbnail-fallback" style="display: none;">
                            <asp:Literal ID="ltFallbackIcon" runat="server" />
                        </div>
                    </div>
                    <div class="module-content">
                        <span class="module-category">
                            <asp:Literal ID="ltCategory" runat="server" />
                        </span>
                        <h3 class="module-title">
                            <asp:Literal ID="ltTitle" runat="server" />
                        </h3>
                        <p class="module-description">
                            <asp:Literal ID="ltDescription" runat="server" />
                        </p>
                        <div class="module-meta">
                            <div class="meta-item">
                                <span>⏱️</span>
                                <asp:Literal ID="ltDuration" runat="server" />
                            </div>
                            <div class="meta-item">
                                <span>📊</span>
                                <asp:Literal ID="ltDifficulty" runat="server" />
                            </div>
                        </div>
                        <asp:HyperLink ID="hlEnroll" runat="server" CssClass="btn-enroll" NavigateUrl="/Pages/Public/Login.aspx">
                            Enroll Now
                        </asp:HyperLink>
                    </div>
                </div>
            </ItemTemplate>
            
            <FooterTemplate>
                </div>
            </FooterTemplate>
        </asp:Repeater>
        
        <!-- No modules message -->
        <asp:Panel ID="pnlNoModules" runat="server" CssClass="no-modules" Visible="false">
            <div class="no-modules-icon">📚</div>
            <h3>No Modules Available</h3>
            <p>Check back soon for new EQ learning modules.</p>
            <a href="/Pages/Public/HomePage.aspx" class="btn-cta">Return to Home</a>
        </asp:Panel>

        <!-- CTA Section -->
        <div class="cta-section">
            <h3 class="cta-title">Ready to Master Your Emotions?</h3>
            <p class="cta-text">Create your free account to access all modules, track your progress, and join our community of learners.</p>
            <a href="/Pages/Public/Register.aspx" class="btn-cta">
                Create Free Account
                <span>→</span>
            </a>
        </div>
    </section>
</asp:Content>