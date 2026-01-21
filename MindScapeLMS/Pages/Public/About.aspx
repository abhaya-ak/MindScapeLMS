<%@ Page Title="About MindScape - Our Mission & Team" Language="C#" MasterPageFile="~/Pages/Public/Public.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="MindScapeLMS.Pages.Public.About" %>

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

        /* Page Header */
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

        .header-container {
           position: relative;
            z-index: 2;
             max-width: 900px;
             margin: 0 auto;
            text-align: center;
        }

        .page-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #F3F0FF;
            padding: 8px 24px;
            border-radius: 50px;
            font-size: 14px;
            font-weight: 600;
            color: #7C5DFA;
            margin-bottom: 24px;
        }

        .page-title {
            font-size: 56px;
            font-weight: 800;
            line-height: 1.1;
            color: #1A1A1A;
            margin-bottom: 24px;
            letter-spacing: -0.02em;
        }

        .page-title .gradient-text {
            background: linear-gradient(135deg, #7C5DFA 0%, #5B3DCB 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-subtitle {
            font-size: 20px;
            line-height: 1.7;
            color: #525252;
            max-width: 600px;
            margin: 0 auto;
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


        /* Content Sections */
        .content-section {
            padding: 100px 24px;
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

        /* Mission & Vision */
        .mission-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 60px;
            align-items: start;
        }

        .mission-card {
            background: white;
            border: 1px solid #E5E5E5;
            padding: 48px 40px;
            border-radius: 24px;
            transition: all 0.3s ease;
            height: 100%;
        }

        .mission-card:hover {
            border-color: #7C5DFA;
            transform: translateY(-8px);
            box-shadow: 0 20px 50px rgba(124, 93, 250, 0.12);
        }

        .mission-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            margin-bottom: 32px;
        }

        .mission-card h3 {
            font-size: 28px;
            font-weight: 700;
            color: #1A1A1A;
            margin-bottom: 16px;
        }

        .mission-card p {
            font-size: 16px;
            line-height: 1.7;
            color: #525252;
            margin-bottom: 24px;
        }

        /* Story Section */
        .story-section {
            background: #F8F9FF;
        }

        .story-content {
            max-width: 800px;
            margin: 0 auto;
            text-align: center;
        }

        .story-content p {
            font-size: 18px;
            line-height: 1.8;
            color: #525252;
            margin-bottom: 32px;
        }

        .story-stats {
            display: flex;
            justify-content: center;
            gap: 60px;
            margin-top: 48px;
            flex-wrap: wrap;
        }

        .story-stat {
            text-align: center;
        }

        .story-stat h4 {
            font-size: 42px;
            font-weight: 700;
            color: #7C5DFA;
            margin-bottom: 8px;
        }

        .story-stat p {
            font-size: 16px;
            color: #737373;
            margin: 0;
        }

        /* Values Section */
        .values-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
        }

        .value-card {
            background: white;
            border: 1px solid #E5E5E5;
            padding: 40px 32px;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .value-card:hover {
            border-color: #7C5DFA;
            transform: translateY(-8px);
            box-shadow: 0 16px 40px rgba(124, 93, 250, 0.12);
        }

        .value-number {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #7C5DFA 0%, #9D7EFF 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: 700;
            color: white;
            margin: 0 auto 24px;
        }

        .value-card h4 {
            font-size: 22px;
            font-weight: 700;
            color: #1A1A1A;
            margin-bottom: 16px;
        }

        .value-card p {
            font-size: 15px;
            line-height: 1.7;
            color: #525252;
            margin: 0;
        }

        /* Team Section */
        .team-section {
            background: #F8F9FF;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 32px;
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
            width: 120px;
            height: 120px;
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
            margin-bottom: 8px;
        }

        .team-card .role {
            font-size: 16px;
            font-weight: 600;
            color: #7C5DFA;
            margin-bottom: 12px;
        }

        .team-card .specialty {
            font-size: 14px;
            color: #737373;
            line-height: 1.6;
        }

/* Team Section */
.team-section {
    background: #F7F7F7;
    padding: 80px 0;
}

.team-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 32px;
    margin-top: 50px;
}

/* Team Card */
.team-card {
    background: #ffffff;
    border-radius: 18px;
    padding: 20px;
    text-align: center;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    box-shadow: 0 12px 32px rgba(0, 0, 0, 0.08);
    overflow: hidden;
}

.team-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 24px 48px rgba(123, 97, 255, 0.18);
}

/* Rectangular Image */
.team-image {
    width: 100%;
    height: 280px;
    object-fit: cover;
    border-radius: 14px;
    margin-bottom: 18px;
}

/* Name */
.team-card h4 {
    font-size: 1.15rem;
    font-weight: 600;
    color: #2D2D2D;
    margin-bottom: 6px;
}

/* Role */
.team-card .role {
    font-size: 0.95rem;
    color: #7B61FF;
    font-weight: 500;
}


        /* Goals Section */
        .goals-timeline {
            max-width: 800px;
            margin: 0 auto;
            position: relative;
        }

        .goals-timeline::before {
            content: '';
            position: absolute;
            left: 24px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: linear-gradient(180deg, #7C5DFA 0%, #9D7EFF 100%);
        }

        .goal-item {
            display: flex;
            align-items: flex-start;
            gap: 24px;
            margin-bottom: 48px;
            position: relative;
        }

        .goal-icon {
            width: 50px;
            height: 50px;
            background: white;
            border: 2px solid #7C5DFA;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            flex-shrink: 0;
            position: relative;
            z-index: 1;
        }

        .goal-content {
            flex: 1;
            background: white;
            border: 1px solid #E5E5E5;
            padding: 32px;
            border-radius: 16px;
            transition: all 0.3s ease;
        }

        .goal-content:hover {
            border-color: #7C5DFA;
            box-shadow: 0 12px 32px rgba(124, 93, 250, 0.1);
        }

        .goal-year {
            font-size: 14px;
            font-weight: 600;
            color: #7C5DFA;
            margin-bottom: 8px;
        }

        .goal-content h4 {
            font-size: 20px;
            font-weight: 700;
            color: #1A1A1A;
            margin-bottom: 12px;
        }

        .goal-content p {
            font-size: 15px;
            line-height: 1.7;
            color: #525252;
            margin: 0;
        }

        /* CTA Section */
        .cta-section {
            background: linear-gradient(135deg, #7C5DFA 0%, #5B3DCB 100%);
            padding: 100px 24px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .cta-section::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -20%;
            width: 800px;
            height: 800px;
            background: radial-gradient(circle, rgba(255, 255, 255, 0.1) 0%, transparent 70%);
            border-radius: 50%;
        }

        .cta-container {
            max-width: 800px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .cta-container h2 {
            font-size: 42px;
            font-weight: 800;
            color: white;
            margin-bottom: 24px;
            letter-spacing: -0.02em;
        }

        .cta-container p {
            font-size: 20px;
            color: rgba(255, 255, 255, 0.9);
            margin-bottom: 40px;
        }

        .btn-cta {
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

        .btn-cta:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 32px rgba(0, 0, 0, 0.25);
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .mission-grid,
            .values-grid {
                grid-template-columns: 1fr;
                gap: 32px;
            }

            .team-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .page-title {
                font-size: 42px;
            }

            .section-header h2,
            .cta-container h2 {
                font-size: 36px;
            }
        }

        @media (max-width: 768px) {
            .page-header,
            .content-section {
                padding: 60px 20px;
            }

            .page-title {
                font-size: 36px;
            }

            .team-grid {
                grid-template-columns: 1fr;
            }

            .story-stats {
                gap: 32px;
            }

            .story-stat h4 {
                font-size: 32px;
            }

            .section-header h2,
            .cta-container h2 {
                font-size: 32px;
            }

            .goals-timeline::before {
                left: 20px;
            }

            .goal-item {
                gap: 16px;
            }
        }
    </style>

    <!-- Page Header -->
    <section class="page-header">
        <div class="header-container">
            <div class="page-badge">About MindScape</div>
            <h1 class="page-title">Building Emotional Intelligence <span class="gradient-text">for Everyone</span></h1>
            <p class="page-subtitle">We're on a mission to make emotional intelligence education accessible, practical, and transformative for individuals worldwide.</p>
        </div>
    </section>

    <!-- Mission & Vision -->
    <section class="content-section">
        <div class="section-container">
            <div class="mission-grid">
                <div class="mission-card">
                    <div class="mission-icon">🎯</div>
                    <h3>Our Mission</h3>
                    <p>To democratize emotional intelligence education by providing accessible, evidence-based tools and resources that empower individuals to understand, manage, and transform their emotional lives for better personal and professional outcomes.</p>
                    <div style="font-size: 14px; color: #7C5DFA; font-weight: 600;">Making EQ accessible to all</div>
                </div>
                <div class="mission-card">
                    <div class="mission-icon">🚀</div>
                    <h3>Our Vision</h3>
                    <p>To create a world where emotional intelligence is as fundamental as academic education, where people from all walks of life have the tools to build emotional resilience, foster meaningful connections, and lead more fulfilling lives.</p>
                    <div style="font-size: 14px; color: #7C5DFA; font-weight: 600;">Transforming emotional health globally</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Story -->
    <section class="content-section story-section">
        <div class="section-container">
            <div class="section-header">
                <div class="section-tag">OUR JOURNEY</div>
                <h2>How It All Began</h2>
            </div>
            <div class="story-content">
                <p>MindScape was founded in 2023 by a team of psychologists, educators, and technologists who recognized a critical gap in emotional education. Despite growing awareness about mental health, practical emotional intelligence tools remained inaccessible to most people.</p>
                <p>We started with a simple idea: What if learning about emotions could be as engaging as learning any other skill? Combining psychological research with interactive technology, we built a platform that makes emotional growth measurable, engaging, and achievable for everyone.</p>
                <p>Today, we serve thousands of learners across the globe, continuously evolving our platform based on user feedback and the latest psychological research.</p>
                <div class="story-stats">
                    <div class="story-stat">
                        <h4>2,500+</h4>
                        <p>Active Learners</p>
                    </div>
                    <div class="story-stat">
                        <h4>15+</h4>
                        <p>Countries Reached</p>
                    </div>
                    <div class="story-stat">
                        <h4>98%</h4>
                        <p>Satisfaction Rate</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Values -->
    <section class="content-section">
        <div class="section-container">
            <div class="section-header">
                <div class="section-tag">OUR VALUES</div>
                <h2>What Guides Us</h2>
                <p>These principles shape everything we do at MindScape</p>
            </div>
            <div class="values-grid">
                <div class="value-card">
                    <div class="value-number">1</div>
                    <h4>Empathy First</h4>
                    <p>We design with compassion, understanding that every emotional journey is unique and deserves respect and support.</p>
                </div>
                <div class="value-card">
                    <div class="value-number">2</div>
                    <h4>Evidence-Based</h4>
                    <p>Every tool and course is grounded in psychological research and validated by mental health professionals.</p>
                </div>
                <div class="value-card">
                    <div class="value-number">3</div>
                    <h4>Accessibility</h4>
                    <p>We believe emotional intelligence education should be available to everyone, regardless of background or resources.</p>
                </div>
            </div>
        </div>
    </section>

   <!-- Meet Our Team -->
<section class="content-section team-section">
    <div class="section-container">
        <div class="section-header">
            <div class="section-tag">OUR TEAM</div>
            <h2>Meet The Minds Behind MindScape</h2>
            <p>Passionate professionals shaping emotional education</p>
        </div>

        <div class="team-grid">

            <div class="team-card">
                <img src="/assets/images/team/anuska.jpeg" alt="Anuska Rauniyar" class="team-image">
                <h4>Anuska Rauniyar</h4>
                <p class="role">CEO & Co-Founder</p>
            </div>

            <div class="team-card">
                <img src="/assets/images/team/pragati.jpeg" alt="Pragati Shrestha" class="team-image">
                <h4>Pragati Shrestha</h4>
                <p class="role">Head of Psychology</p>
            </div>

            <div class="team-card">
                <img src="/assets/images/team/abhaya.jpeg" alt="Abhaya Kunwar" class="team-image">
                <h4>Abhaya Kunwar</h4>
                <p class="role">Lead Developer</p>
            </div>

            <div class="team-card">
                <img src="/assets/images/team/rupa.jpeg" alt="Rupa Shrestha" class="team-image">
                <h4>Rupa Shrestha</h4>
                <p class="role">Content Director</p>
            </div>

        </div>
    </div>
</section>


    <!-- Our Goals -->
    <section class="content-section">
        <div class="section-container">
            <div class="section-header">
                <div class="section-tag">OUR ROADMAP</div>
                <h2>Where We're Heading</h2>
                <p>Our vision for the future of emotional intelligence education</p>
            </div>
            <div class="goals-timeline">
                <div class="goal-item">
                    <div class="goal-icon">🎯</div>
                    <div class="goal-content">
                        <div class="goal-year">2024</div>
                        <h4>Expand Course Library</h4>
                        <p>Launch 20+ new specialized modules covering topics like emotional resilience in the workplace, family dynamics, and stress management techniques.</p>
                    </div>
                </div>
                <div class="goal-item">
                    <div class="goal-icon">🌍</div>
                    <div class="goal-content">
                        <div class="goal-year">2025</div>
                        <h4>Global Accessibility</h4>
                        <p>Translate platform into 5 new languages and establish partnerships with educational institutions in underserved communities.</p>
                    </div>
                </div>
                <div class="goal-item">
                    <div class="goal-icon">🤝</div>
                    <div class="goal-content">
                        <div class="goal-year">2026</div>
                        <h4>Corporate Partnerships</h4>
                        <p>Develop enterprise solutions to help organizations build emotionally intelligent workplaces and teams.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Final CTA -->
    <section class="cta-section">
        <div class="cta-container">
            <h2>Join Our Emotional Intelligence Revolution</h2>
            <p>Be part of a community transforming how the world understands and manages emotions</p>
            <a href="/Pages/Public/Register.aspx" class="btn-cta">Start Your EQ Journey →</a>
        </div>
    </section>
</asp:Content>