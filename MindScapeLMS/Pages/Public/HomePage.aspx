<%@ Page Title="MindScape - Master Your Emotions" Language="C#" MasterPageFile="~/Pages/Public/Public.Master" AutoEventWireup="true" CodeBehind="HomePage.aspx.cs" Inherits="MindScapeLMS.Pages.Public.HomePage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: #FAFAFA;
            color: #1A1A1A;
        }

        /* Hero Section */
        .hero-section {
            background: linear-gradient(180deg, #F8F9FF 0%, #FFFFFF 100%);
            padding: 120px 24px 80px;
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -20%;
            width: 800px;
            height: 800px;
            background: radial-gradient(circle, rgba(124, 93, 250, 0.08) 0%, transparent 70%);
            border-radius: 50%;
        }

        .hero-container {
            max-width: 1280px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
            position: relative;
            z-index: 1;
        }

        .hero-content {
            max-width: 580px;
        }

        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #F3F0FF;
            padding: 8px 16px;
            border-radius: 50px;
            font-size: 14px;
            font-weight: 600;
            color: #7C5DFA;
            margin-bottom: 24px;
        }

        .hero-content h1 {
            font-size: 56px;
            font-weight: 800;
            line-height: 1.1;
            color: #1A1A1A;
            margin-bottom: 24px;
            letter-spacing: -0.02em;
        }

        .hero-content .gradient-text {
            background: linear-gradient(135deg, #7C5DFA 0%, #5B3DCB 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-content p {
            font-size: 18px;
            line-height: 1.7;
            color: #525252;
            margin-bottom: 36px;
        }

        .hero-actions {
            display: flex;
            gap: 16px;
            align-items: center;
            flex-wrap: wrap;
        }



        .btn-hero-primary {
            background: #7C5DFA;
            color: white;
            padding: 16px 32px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 14px rgba(124, 93, 250, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-hero-primary:hover {
            background: #6445E0;
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(124, 93, 250, 0.4);
        }

        .btn-hero-secondary {
            background: transparent;
            color: #7C5DFA;
            padding: 16px 32px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            font-size: 16px;
            border: 2px solid #E5E5E5;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-hero-secondary:hover {
            border-color: #7C5DFA;
            background: #F8F9FF;
        }

        .hero-stats {
            display: flex;
            gap: 48px;
            margin-top: 48px;
        }

        .stat-item h4 {
            font-size: 36px;
            font-weight: 700;
            color: #7C5DFA;
            margin-bottom: 4px;
        }

        .stat-item p {
            font-size: 14px;
            color: #737373;
            margin: 0;
        }

        .hero-visual {
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .visual-main {
            width: 100%;
            max-width: 520px;
            height: 480px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            border-radius: 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 48px;
            box-shadow: 0 20px 60px rgba(124, 93, 250, 0.25);
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

        .visual-main::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 70%);
        }

        .visual-icon {
            font-size: 120px;
            margin-bottom: 24px;
            position: relative;
            z-index: 1;
        }

        .visual-text {
            text-align: center;
            color: white;
            position: relative;
            z-index: 1;
        }

        .visual-text h3 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .visual-text p {
            font-size: 16px;
            opacity: 0.9;
            margin: 0;
        }

        .floating-card {
            position: absolute;
            background: white;
            padding: 20px;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            animation: float 3s ease-in-out infinite;
        }

      .floating-card-1 {
    position: absolute;
    top: -30px;
    left: -40px;
    z-index: 5; /* higher than main visual */
}


        .floating-card-2 {
            bottom: 10%;
            right: -10%;
            width: 160px;
            z-index: 5;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        /* Features Section */
        .features-section {
            padding: 100px 24px;
            background: white;
        }

        .section-container {
            max-width: 1280px;
            margin: 0 auto;
        }

        .section-header {
            text-align: center;
            max-width: 700px;
            margin: 0 auto 64px;
        }

        .section-tag {
            font-size: 14px;
            font-weight: 600;
            color: #7C5DFA;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            margin-bottom: 16px;
        }

        .section-header h2 {
            font-size: 42px;
            font-weight: 800;
            color: #1A1A1A;
            margin-bottom: 16px;
            letter-spacing: -0.02em;
        }

        .section-header p {
            font-size: 18px;
            color: #525252;
            line-height: 1.7;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
        }

        .feature-card {
            background: #FAFAFA;
            border: 1px solid #E5E5E5;
            padding: 40px 32px;
            border-radius: 20px;
            transition: all 0.3s ease;
            position: relative;
        }

        .feature-card:hover {
            background: white;
            border-color: #7C5DFA;
            transform: translateY(-8px);
            box-shadow: 0 20px 50px rgba(124, 93, 250, 0.12);
        }

        .feature-icon {
            width: 64px;
            height: 64px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            margin-bottom: 24px;
        }

        .feature-card h3 {
            font-size: 22px;
            font-weight: 700;
            color: #1A1A1A;
            margin-bottom: 12px;
        }

        .feature-card p {
            font-size: 15px;
            line-height: 1.7;
            color: #525252;
            margin: 0;
        }

        /* Tools Section */
        .tools-section {
            padding: 100px 24px;
            background: linear-gradient(180deg, #F8F9FF 0%, #FFFFFF 100%);
        }

        .tools-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
        }

        .tool-card {
            background: white;
            border: 1px solid #E5E5E5;
            padding: 32px 24px;
            border-radius: 16px;
            text-align: center;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .tool-card:hover {
            border-color: #7C5DFA;
            transform: translateY(-4px);
            box-shadow: 0 12px 32px rgba(124, 93, 250, 0.08);
        }

        .tool-icon {
            font-size: 48px;
            margin-bottom: 16px;
        }

        .tool-card h4 {
            font-size: 18px;
            font-weight: 600;
            color: #1A1A1A;
            margin-bottom: 8px;
        }

        .tool-card p {
            font-size: 14px;
            color: #737373;
            margin: 0;
        }

        /* Why EQ Section */
        .why-eq-section {
            padding: 100px 24px;
            background: white;
        }

        .why-eq-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 80px;
            align-items: center;
            max-width: 1280px;
            margin: 0 auto;
        }

        .why-eq-content h2 {
            font-size: 42px;
            font-weight: 800;
            color: #1A1A1A;
            margin-bottom: 24px;
            letter-spacing: -0.02em;
        }

        .why-eq-content .lead {
            font-size: 18px;
            line-height: 1.7;
            color: #525252;
            margin-bottom: 32px;
        }

        .benefits-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .benefit-item {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 16px;
            background: #F8F9FF;
            border-radius: 12px;
            transition: all 0.3s ease;
        }

        .benefit-item:hover {
            background: #F3F0FF;
            transform: translateX(8px);
        }

        .benefit-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            flex-shrink: 0;
        }

        .benefit-item span {
            font-size: 16px;
            font-weight: 500;
            color: #1A1A1A;
        }

        .why-eq-visual {
            background: linear-gradient(135deg, #F8F9FF 0%, #E8E5FF 100%);
            border-radius: 24px;
            padding: 48px;
            text-align: center;
            border: 1px solid #E5E5E5;
        }

        .visual-illustration {
            font-size: 180px;
            margin-bottom: 24px;
        }

        /* Team Section */
        .team-section {
            padding: 100px 24px;
            background: #F8F9FF;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .team-card {
            background: white;
            border: 1px solid #E5E5E5;
            padding: 40px 32px;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .team-card:hover {
            border-color: #7C5DFA;
            transform: translateY(-8px);
            box-shadow: 0 16px 40px rgba(124, 93, 250, 0.12);
        }

        .team-avatar {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            margin: 0 auto 20px;
        }

        .team-card h4 {
            font-size: 20px;
            font-weight: 700;
            color: #1A1A1A;
            margin-bottom: 4px;
        }

        .team-card .role {
            font-size: 14px;
            font-weight: 600;
            color: #7C5DFA;
            margin-bottom: 8px;
        }

        .team-card .specialty {
            font-size: 13px;
            color: #737373;
            margin-bottom: 12px;
        }

        .team-card .experience {
            font-size: 13px;
            color: #A3A3A3;
        }

        /* Roleplay Section */
        .roleplay-section {
            padding: 100px 24px;
            background: linear-gradient(135deg, #7C5DFA 0%, #5B3DCB 100%);
            position: relative;
            overflow: hidden;
        }

        .roleplay-section::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -20%;
            width: 1000px;
            height: 1000px;
            background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 70%);
            border-radius: 50%;
        }

        .roleplay-container {
            max-width: 1000px;
            margin: 0 auto;
            text-align: center;
            position: relative;
            z-index: 1;
        }

        .roleplay-container h2 {
            font-size: 42px;
            font-weight: 800;
            color: white;
            margin-bottom: 16px;
            letter-spacing: -0.02em;
        }

        .roleplay-container .subtitle {
            font-size: 20px;
            color: rgba(255, 255, 255, 0.9);
            margin-bottom: 48px;
        }

        .roleplay-features {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            margin-bottom: 48px;
        }

        .roleplay-feature {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 28px 20px;
            border-radius: 16px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        .roleplay-feature:hover {
            background: rgba(255, 255, 255, 0.25);
            transform: translateY(-4px);
        }

        .roleplay-feature-icon {
            font-size: 36px;
            margin-bottom: 12px;
        }

        .roleplay-feature h5 {
            font-size: 16px;
            font-weight: 600;
            color: white;
            margin-bottom: 8px;
        }

        .roleplay-feature p {
            font-size: 14px;
            color: rgba(255, 255, 255, 0.85);
            margin: 0;
        }

        .btn-roleplay {
            background: white;
            color: #7C5DFA;
            padding: 18px 40px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            font-size: 18px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
        }

        .btn-roleplay:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 32px rgba(0, 0, 0, 0.25);
        }

        /* Testimonials Section */
        .testimonials-section {
            padding: 100px 24px;
            background: white;
        }

        .testimonials-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
            max-width: 1280px;
            margin: 0 auto;
        }

        .testimonial-card {
            background: #F8F9FF;
            border: 1px solid #E5E5E5;
            padding: 32px;
            border-radius: 20px;
            transition: all 0.3s ease;
        }

        .testimonial-card:hover {
            border-color: #7C5DFA;
            transform: translateY(-4px);
            box-shadow: 0 12px 32px rgba(124, 93, 250, 0.1);
        }

        .stars {
            color: #FFB800;
            font-size: 18px;
            margin-bottom: 16px;
        }

        .testimonial-card .quote {
            font-size: 15px;
            line-height: 1.7;
            color: #1A1A1A;
            margin-bottom: 20px;
        }

        .author {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .author-avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .author-info h6 {
            font-size: 14px;
            font-weight: 600;
            color: #1A1A1A;
            margin: 0 0 2px 0;
        }

        .author-info p {
            font-size: 12px;
            color: #737373;
            margin: 0;
        }

        /* CTA Section */
        .cta-section {
            padding: 120px 24px;
            background: linear-gradient(180deg, #F8F9FF 0%, #FFFFFF 100%);
            text-align: center;
        }

        .cta-content {
            max-width: 800px;
            margin: 0 auto;
        }

        .cta-content h2 {
            font-size: 48px;
            font-weight: 800;
            color: #1A1A1A;
            margin-bottom: 20px;
            letter-spacing: -0.02em;
        }

        .cta-content p {
            font-size: 20px;
            color: #525252;
            margin-bottom: 40px;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .hero-container,
            .why-eq-grid {
                grid-template-columns: 1fr;
                gap: 48px;
            }

            .features-grid,
            .team-grid,
            .testimonials-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .tools-grid,
            .roleplay-features {
                grid-template-columns: repeat(2, 1fr);
            }

            .hero-content h1 {
                font-size: 42px;
            }

            .section-header h2,
            .why-eq-content h2,
            .roleplay-container h2,
            .cta-content h2 {
                font-size: 36px;
            }
        }

        @media (max-width: 768px) {
            .hero-section,
            .features-section,
            .tools-section,
            .why-eq-section,
            .team-section,
            .roleplay-section,
            .testimonials-section,
            .cta-section {
                padding: 60px 20px;
            }

            .hero-content h1 {
                font-size: 36px;
            }

            .features-grid,
            .tools-grid,
            .team-grid,
            .testimonials-grid,
            .roleplay-features {
                grid-template-columns: 1fr;
            }

            .hero-stats {
                gap: 32px;
            }

            .floating-card {
                display: none;
            }

            .section-header h2,
            .why-eq-content h2,
            .roleplay-container h2,
            .cta-content h2 {
                font-size: 32px;
            }
        }
    </style>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-container">
            <div class="hero-content">
                <div class="hero-badge">
                    ✨ Your Personal Emotional Intelligence Learning Platform
                </div>
                <h1>Master Your Emotions. <span class="gradient-text">Transform Your Mind.</span></h1>
                <p>Learn self-awareness, empathy, stress management, and communication skills through interactive courses, quizzes, mood tracking, and practical tools.</p>
                <div class="hero-actions">
                    <a href="/Pages/Public/Register.aspx" class="btn-hero-primary">
                        Start Learning Free
                        <span>→</span>
                    </a>
                    <a href="#features" class="btn-hero-secondary">
                        Explore Modules
                        <span>↓</span>
                    </a>
                </div>
                <div class="hero-stats">
                    <div class="stat-item">
                        <h4>2,500+</h4>
                        <p>Active Learners</p>
                    </div>
                    <div class="stat-item">
                        <h4>15+</h4>
                        <p>EQ Modules</p>
                    </div>
                    <div class="stat-item">
                        <h4>94%</h4>
                        <p>Success Rate</p>
                    </div>
                </div>
            </div>
            <div class="hero-visual">
                <div class="floating-card floating-card-1">
                    <div style="font-size: 32px; margin-bottom: 8px;">📈</div>
                    <div style="font-size: 12px; font-weight: 600; color: #1A1A1A;">EQ Progress</div>
                    <div style="font-size: 11px; color: #737373;">+24% this week</div>
                </div>
                <div class="visual-main">
                    <div>
<img src="/Assets/logo/logo1.png"
     alt="MindScape Logo"
     class="logo-image"
     runat="server"
     style="
        width: auto;
        height: 200px;
        filter: drop-shadow(0 10px 25px rgba(123, 97, 255, 0.35));
        z-index: 1;
     " />
                    </div>
                    <div class="visual-text">
                        <h3>Structured Learning Path</h3>
                        <p>Expert-designed courses and tools</p>
                    </div>
                </div>
                <div class="floating-card floating-card-2">
                    <div style="font-size: 32px; margin-bottom: 8px;">😊</div>
                    <div style="font-size: 12px; font-weight: 600; color: #1A1A1A;">Mood Tracker</div>
                    <div style="font-size: 11px; color: #737373;">5 days streak</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features-section" id="features">
        <div class="section-container">
            <div class="section-header">
                <div class="section-tag">WHAT WE OFFER</div>
                <h2>Everything You Need to Build EQ</h2>
                <p>Comprehensive courses, tools, and resources designed by psychology experts to help you understand and master your emotions</p>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">📚</div>
                    <h3>EQ Learning Modules</h3>
                    <p>Bite-sized lessons designed to improve your self-awareness, empathy, communication, and emotional control.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📝</div>
                    <h3>Interactive Quizzes</h3>
                    <p>Test your emotional intelligence with engaging quizzes after each module and track your improvement over time.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🎭</div>
                    <h3>Real-Life Roleplay</h3>
                    <p>Practice important conversations and understand emotional responses instantly through scenario-based learning.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Tools Section -->
    <section class="tools-section">
        <div class="section-container">
            <div class="section-header">
                <div class="section-tag">INTERACTIVE TOOLS</div>
                <h2>Track Your Emotional Growth</h2>
                <p>Use interactive tools to analyze your mood, track your progress, and build emotional resilience over time</p>
            </div>
            <div class="tools-grid">
                <div class="tool-card">
                    <div class="tool-icon">📊</div>
                    <h4>EQ Tracker</h4>
                    <p>Visualize emotional patterns</p>
                </div>
                <div class="tool-card">
                    <div class="tool-icon">💭</div>
                    <h4>Mood Logs</h4>
                    <p>Daily emotional tracking</p>
                </div>
                <div class="tool-card">
                    <div class="tool-icon">🫁</div>
                    <h4>Mindful Breathing</h4>
                    <p>Guided breathing exercises</p>
                </div>
                <div class="tool-card">
                    <div class="tool-icon">📝</div>
                    <h4>Reflection Journal</h4>
                    <p>Document your growth</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Why EQ Section -->
    <section class="why-eq-section">
        <div class="why-eq-grid">
            <div class="why-eq-content">
                <div class="section-tag">THE SCIENCE</div>
                <h2>Why EQ Matters More Than Ever</h2>
                <p class="lead">Emotional Intelligence (EQ) determines how you react under pressure, build relationships, manage stress, and succeed in both personal and professional life. MindScape helps you understand and improve your emotions through structured learning, quizzes, and real-life simulations.</p>
                <div class="benefits-list">
                    <div class="benefit-item">
                        <div class="benefit-icon">✓</div>
                        <span>Understand and regulate your emotions</span>
                    </div>
                    <div class="benefit-item">
                        <div class="benefit-icon">✓</div>
                        <span>Improve communication and empathy</span>
                    </div>
                    <div class="benefit-item">
                        <div class="benefit-icon">✓</div>
                        <span>Build healthier relationships</span>
                    </div>
                    <div class="benefit-item">
                        <div class="benefit-icon">✓</div>
                        <span>Manage stress effectively</span>
                    </div>
                    <div class="benefit-item">
                        <div class="benefit-icon">✓</div>
                        <span>Make better decisions under pressure</span>
                    </div>
                </div>
            </div>
            <div class="why-eq-visual">
                <div class="visual-illustration">🌱</div>
                <h3 style="font-size: 24px; font-weight: 700; color: #1A1A1A; margin-bottom: 12px;">Personal Growth</h3>
                <p style="font-size: 15px; color: #525252; margin: 0;">Track your emotional development journey</p>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section class="team-section">
        <div class="section-container">
            <div class="section-header">
                <div class="section-tag">OUR EXPERTS</div>
                <h2>Meet Our Expert Advisors</h2>
                <p>Learn from experienced professionals in psychology and emotional intelligence</p>
            </div>
            <div class="team-grid">
                <div class="team-card">
                    <div class="team-avatar">👩‍⚕️</div>
                    <h4>Dr. Aditi Sharma</h4>
                    <p class="role">Clinical Psychologist (M.Phil)</p>
                    <p class="specialty">Behavioural Therapy, Stress Management</p>
                    <p class="experience">7+ years experience</p>
                </div>
                <div class="team-card">
                    <div class="team-avatar">👨‍⚕️</div>
                    <h4>Dr. Sandeep Thapa</h4>
                    <p class="role">Counsellor & EQ Specialist</p>
                    <p class="specialty">Emotional Intelligence Coaching</p>
                    <p class="experience">5+ years experience</p>
                </div>
                <div class="team-card">
                    <div class="team-avatar">👩‍⚕️</div>
                    <h4>Dr. Maya Karki</h4>
                    <p class="role">Child & Adolescent Psychologist</p>
                    <p class="specialty">Mindfulness + Emotional Development</p>
                    <p class="experience">6+ years experience</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Roleplay Section -->
    <section class="roleplay-section">
        <div class="roleplay-container">
            <h2>💬 Practice Real-Life Scenarios</h2>
            <p class="subtitle">Learn through interactive roleplay simulations and get instant feedback on your emotional responses</p>
            <div class="roleplay-features">
                <div class="roleplay-feature">
                    <div class="roleplay-feature-icon">🎭</div>
                    <h5>Scenario-Based Learning</h5>
                    <p>Practice real conversations</p>
                </div>
                <div class="roleplay-feature">
                    <div class="roleplay-feature-icon">🔄</div>
                    <h5>Branching Outcomes</h5>
                    <p>See how choices affect results</p>
                </div>
                <div class="roleplay-feature">
                    <div class="roleplay-feature-icon">📊</div>
                    <h5>Instant Feedback</h5>
                    <p>Learn from your decisions</p>
                </div>
                <div class="roleplay-feature">
                    <div class="roleplay-feature-icon">🎯</div>
                    <h5>Skill Building</h5>
                    <p>Improve emotional responses</p>
                </div>
            </div>
            <a href="/Pages/Public/Register.aspx" class="btn-roleplay">Try Roleplay Simulator →</a>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="testimonials-section">
        <div class="section-container">
            <div class="section-header">
                <div class="section-tag">SUCCESS STORIES</div>
                <h2>What Our Users Say</h2>
                <p>Real stories from people transforming their emotional intelligence</p>
            </div>
            <div class="testimonials-grid">
                <div class="testimonial-card">
                    <div class="stars">⭐⭐⭐⭐⭐</div>
                    <p class="quote">"MindScape helped me understand my stress patterns and respond more thoughtfully. The mood tracker is incredibly insightful."</p>
                    <div class="author">
                        <div class="author-avatar">👤</div>
                        <div class="author-info">
                            <h6>Anushka R.</h6>
                            <p>Learner since 2024</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="stars">⭐⭐⭐⭐⭐</div>
                    <p class="quote">"The roleplay scenarios were eye-opening. I finally understand how to handle difficult conversations with empathy."</p>
                    <div class="author">
                        <div class="author-avatar">👤</div>
                        <div class="author-info">
                            <h6>Rajesh K.</h6>
                            <p>Learner since 2024</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="stars">⭐⭐⭐⭐⭐</div>
                    <p class="quote">"The structured courses and quizzes made learning EQ so much easier. I can see real improvement in my daily interactions."</p>
                    <div class="author">
                        <div class="author-avatar">👤</div>
                        <div class="author-info">
                            <h6>Priya S.</h6>
                            <p>Learner since 2024</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
        <div class="cta-content">
            <h2>Ready to Master Your Emotions?</h2>
            <p>Join thousands of users improving their emotional intelligence every day</p>
            <div class="hero-actions">
                <a href="/Pages/Public/Register.aspx" class="btn-hero-primary">Get Started Free →</a>
            </div>
        </div>
    </section>
</asp:Content>