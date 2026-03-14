<%-- <html>
<body>
<div align="center">

<h2><%= "Hello World!" %></h2> <br><br>

<h1><a href="books">BookList</a></h1> <br><br>





</div>
</body>
</html>
 --%>
 
 
 
 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<html>
<head>
<meta charset="UTF-8">
<title>BookVault — Home</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;1,400&family=Lato:wght@300;400;500&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  :root {
    --ink:    #0d1117;
    --paper:  #faf7f2;
    --navy:   #14213d;
    --gold:   #c9a84c;
    --gold-lt:#e8d5a3;
    --muted:  #8a8070;
    --border: #d9d0be;
  }

  html, body {
    height: 100%;
  }

  body {
    min-height: 100vh;
    background-color: var(--navy);
    background-image:
      radial-gradient(ellipse at 15% 50%, rgba(201,168,76,.08) 0%, transparent 55%),
      radial-gradient(ellipse at 85% 20%, rgba(201,168,76,.06) 0%, transparent 45%),
      url("data:image/svg+xml,%3Csvg width='80' height='80' viewBox='0 0 80 80' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23c9a84c' fill-opacity='0.05'%3E%3Cpath d='M50 50v-5h-3v5h-5v3h5v5h3v-5h5v-3h-5zm0-40v-5h-3v5h-5v3h5v5h3v-5h5v-3h-5zM10 50v-5H7v5H2v3h5v5h3v-5h5v-3h-5zm0-40v-5H7v5H2v3h5v5h3v-5h5v-3h-5z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Lato', sans-serif;
    padding: 40px 16px;
    position: relative;
    overflow: hidden;
  }

  /* Decorative circles */
  body::before {
    content: '';
    position: fixed;
    top: -100px; left: -100px;
    width: 400px; height: 400px;
    border: 1px solid rgba(201,168,76,.08);
    border-radius: 50%;
    pointer-events: none;
  }
  body::after {
    content: '';
    position: fixed;
    bottom: -120px; right: -80px;
    width: 480px; height: 480px;
    border: 1px solid rgba(201,168,76,.06);
    border-radius: 50%;
    pointer-events: none;
  }

  .hero {
    text-align: center;
    position: relative;
    z-index: 1;
    max-width: 520px;
  }

  .logo-ring {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 88px; height: 88px;
    border: 2px solid rgba(201,168,76,.35);
    border-radius: 50%;
    font-size: 2.4rem;
    margin-bottom: 28px;
    position: relative;
    animation: pulse 3s ease-in-out infinite;
  }

  .logo-ring::before {
    content: '';
    position: absolute;
    inset: 6px;
    border: 1px solid rgba(201,168,76,.18);
    border-radius: 50%;
  }

  @keyframes pulse {
    0%, 100% { box-shadow: 0 0 0 0 rgba(201,168,76,.0); }
    50%       { box-shadow: 0 0 0 12px rgba(201,168,76,.07); }
  }

  .eyebrow {
    font-size: .72rem;
    letter-spacing: .2em;
    text-transform: uppercase;
    color: var(--gold);
    font-weight: 500;
    margin-bottom: 14px;
  }

  h1 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(2.4rem, 5vw, 3.2rem);
    font-weight: 700;
    color: var(--gold-lt);
    line-height: 1.15;
    margin-bottom: 8px;
  }

  h1 em {
    font-style: italic;
    color: var(--gold);
  }

  .tagline {
    font-size: .9rem;
    color: rgba(232,213,163,.45);
    font-weight: 300;
    letter-spacing: .06em;
    margin-bottom: 48px;
  }

  /* Hello World */
  .hello-badge {
    display: inline-block;
    background: rgba(201,168,76,.1);
    border: 1px solid rgba(201,168,76,.2);
    color: var(--gold-lt);
    font-family: 'Playfair Display', serif;
    font-size: 1rem;
    font-style: italic;
    padding: 10px 24px;
    border-radius: 2px;
    margin-bottom: 40px;
    letter-spacing: .02em;
  }

  .divider-ornament {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 40px;
    color: rgba(201,168,76,.3);
    font-size: .7rem;
    letter-spacing: .1em;
  }

  .divider-ornament::before,
  .divider-ornament::after {
    content: '';
    flex: 1;
    height: 1px;
    background: rgba(201,168,76,.2);
  }

  .cta-link {
    display: inline-flex;
    align-items: center;
    gap: 12px;
    padding: 18px 44px;
    background: var(--gold);
    color: var(--navy);
    text-decoration: none;
    border-radius: 2px;
    font-size: .82rem;
    font-weight: 500;
    letter-spacing: .14em;
    text-transform: uppercase;
    transition: background .25s, box-shadow .25s, transform .15s, gap .2s;
    box-shadow: 0 4px 20px rgba(201,168,76,.25);
  }

  .cta-link .arrow {
    font-size: 1rem;
    transition: transform .2s;
  }

  .cta-link:hover {
    background: #d9b85c;
    box-shadow: 0 8px 32px rgba(201,168,76,.40);
    transform: translateY(-2px);
    gap: 18px;
  }

  .cta-link:hover .arrow { transform: translateX(4px); }
  .cta-link:active { transform: translateY(0); }

  .footnote {
    margin-top: 32px;
    font-size: .75rem;
    color: rgba(232,213,163,.22);
    letter-spacing: .06em;
  }
</style>
</head>
<body>

<div class="hero">
  <div class="logo-ring">📚</div>
  <p class="eyebrow">Welcome to</p>
  <h1>Book<em>Vault</em></h1>
  <p class="tagline">Your personal book management system</p>

  <div class="hello-badge">
    <%= "Hello World!" %>
  </div>

  <div class="divider-ornament">✦</div>

  <a href="books" class="cta-link">
    View Book List
    <span class="arrow">→</span>
  </a>

  <p class="footnote">Manage · Organize · Discover</p>
</div>

</body>
</html>
 