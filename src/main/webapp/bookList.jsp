<%-- <%@page import="springmvc_bookmanagementsystem.model.Book"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>
  table { width: 100%; border-collapse: collapse; font-family: sans-serif; }
  th { background: #1a1a2e; color: #e8d5a3; padding: 14px 20px; text-align: left; }
  td { padding: 14px 20px; border-bottom: 1px solid #ddd; }
  tr:hover { background: #fdf8ee; }
</style>

</head>
<body>

<table border="">
<tr>
<th>id</th>
<th>title</th>
<th>author</th>
<th>price</th>
</tr>

<%  List<Book> list =(List<Book>)request.getAttribute("data"); %>



<%if(list!=null) {
           for(Book b:list){
%>


<tr>
<td><%=b.getId()%></td>
<td><%=b.getTitle()%></td>
<td><%=b.getAuthor()%></td>
<td><%=b.getPrice()%></td>

</tr>
</table>

<%} } %>







<table>
  <tr>
    <th>ID</th><th>Title</th><th>Author</th><th>Price</th><th>delete</th><th>update</th>
  </tr>
  <% 
    List<Book> list = (List<Book>) request.getAttribute("data");
    if (list != null) {
      for (Book b : list) { %>
  <tr>
    <td><%= b.getId() %></td>
    <td><%= b.getTitle() %></td>
    <td><%= b.getAuthor() %></td>
    <td><%= b.getPrice() %></td>
    <td><a href="/springmvc_bookmanagementsystem/books/delete?id=<%=b.getId()%>">delete</a></td>
    <td><a href="/springmvc_bookmanagementsystem/editBook.jsp?id=<%=b.getId()%>&&title=<%= b.getTitle()%>&&author=<%= b.getAuthor()%>&&price=<%= b.getPrice() %>">edit</a></td>
  </tr>
  <% } } %>
  
  
  
</table>  
<button><a href="/springmvc_bookmanagementsystem/addBook.jsp">ADDBOOK</a></button>
✅ OUTSIDE the loop
</body>
</html> --%>









<%@page import="springmvc_bookmanagementsystem.model.Book"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book List — BookVault</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Lato:wght@300;400;500&display=swap" rel="stylesheet">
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
    --danger: #b94040;
    --danger-lt: #f9eaea;
  }

  body {
    min-height: 100vh;
    background-color: var(--paper);
    background-image:
      radial-gradient(ellipse at 80% 5%, rgba(201,168,76,.10) 0%, transparent 55%),
      radial-gradient(ellipse at 5% 95%, rgba(20,33,61,.06) 0%, transparent 50%),
      url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23c9a84c' fill-opacity='0.04'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
    font-family: 'Lato', sans-serif;
    padding: 40px 24px 60px;
    color: var(--ink);
  }

  /* ── Page Header ── */
  .page-header {
    max-width: 1000px;
    margin: 0 auto 36px;
    display: flex;
    align-items: flex-end;
    justify-content: space-between;
    gap: 16px;
    flex-wrap: wrap;
  }

  .page-header .left .eyebrow {
    font-size: .7rem;
    letter-spacing: .14em;
    text-transform: uppercase;
    color: var(--gold);
    font-weight: 500;
    margin-bottom: 6px;
  }

  .page-header .left h1 {
    font-family: 'Playfair Display', serif;
    font-size: 2.2rem;
    font-weight: 700;
    color: var(--navy);
    line-height: 1.15;
  }

  .page-header .left h1 span {
    color: var(--gold);
  }

  .btn-add {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 12px 24px;
    background: var(--navy);
    color: var(--gold-lt);
    text-decoration: none;
    border-radius: 2px;
    font-size: .78rem;
    font-weight: 500;
    letter-spacing: .12em;
    text-transform: uppercase;
    transition: background .25s, box-shadow .25s, transform .15s;
    white-space: nowrap;
  }

  .btn-add:hover {
    background: #1c2f54;
    box-shadow: 0 8px 24px rgba(20,33,61,.25);
    transform: translateY(-1px);
  }

  .btn-add .plus {
    font-size: 1.1rem;
    line-height: 1;
  }

  /* ── Table Card ── */
  .table-card {
    max-width: 1000px;
    margin: 0 auto;
    background: #fff;
    border: 1px solid var(--border);
    border-radius: 2px;
    box-shadow: 0 4px 6px rgba(13,17,23,.04), 0 20px 60px rgba(13,17,23,.09);
    overflow: hidden;
  }

  table {
    width: 100%;
    border-collapse: collapse;
  }

  thead tr {
    background: var(--navy);
  }

  th {
    padding: 16px 22px;
    text-align: left;
    font-family: 'Lato', sans-serif;
    font-size: .7rem;
    font-weight: 500;
    letter-spacing: .12em;
    text-transform: uppercase;
    color: var(--gold-lt);
  }

  td {
    padding: 15px 22px;
    border-bottom: 1px solid var(--border);
    font-size: .92rem;
    color: var(--ink);
    vertical-align: middle;
  }

  tbody tr:last-child td { border-bottom: none; }

  tbody tr {
    transition: background .18s;
  }

  tbody tr:hover {
    background: #fdf8ee;
  }

  /* ID badge */
  .id-badge {
    display: inline-block;
    background: var(--paper);
    border: 1px solid var(--border);
    color: var(--muted);
    font-size: .78rem;
    font-weight: 500;
    padding: 3px 9px;
    border-radius: 20px;
    letter-spacing: .04em;
  }

  /* Title & author */
  .book-title {
    font-family: 'Playfair Display', serif;
    font-weight: 600;
    font-size: .97rem;
    color: var(--navy);
  }

  .price {
    font-weight: 500;
    color: #3a6341;
  }

  /* Action links */
  .action-cell {
    display: flex;
    gap: 8px;
    align-items: center;
  }

  .btn-action {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 6px 13px;
    border-radius: 2px;
    font-size: .72rem;
    font-weight: 500;
    letter-spacing: .08em;
    text-transform: uppercase;
    text-decoration: none;
    transition: background .2s, color .2s, box-shadow .2s;
    border: 1.5px solid transparent;
  }

  .btn-edit {
    background: #eef2fc;
    color: #2d4fa0;
    border-color: #c3cff0;
  }
  .btn-edit:hover {
    background: #2d4fa0;
    color: #fff;
    box-shadow: 0 4px 12px rgba(45,79,160,.25);
  }

  .btn-delete {
    background: var(--danger-lt);
    color: var(--danger);
    border-color: #e5b8b8;
  }
  .btn-delete:hover {
    background: var(--danger);
    color: #fff;
    box-shadow: 0 4px 12px rgba(185,64,64,.25);
  }

  /* Empty state */
  .empty-row td {
    text-align: center;
    padding: 60px 22px;
    color: var(--muted);
    font-size: .9rem;
    font-style: italic;
  }

  /* Footer count */
  .table-footer {
    background: var(--paper);
    border-top: 1px solid var(--border);
    padding: 12px 22px;
    font-size: .75rem;
    color: var(--muted);
    letter-spacing: .04em;
  }
</style>
</head>
<body>

  <div class="page-header">
    <div class="left">
      <p class="eyebrow">📚 BookVault</p>
      <h1>Book <span>Collection</span></h1>
    </div>
    <a href="/springmvc_bookmanagementsystem/addBook.jsp" class="btn-add">
      <span class="plus">＋</span> Add Book
    </a>
  </div>

  <div class="table-card">
    <table>
      <thead>
        <tr>
          <th>ID</th>
          <th>Title</th>
          <th>Author</th>
          <th>Price</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <%
          List<Book> list = (List<Book>) request.getAttribute("data");
          if (list != null && !list.isEmpty()) {
            for (Book b : list) {
        %>
        <tr>
          <td><span class="id-badge">#<%= b.getId() %></span></td>
          <td><span class="book-title"><%= b.getTitle() %></span></td>
          <td><%= b.getAuthor() %></td>
          <td><span class="price">₹<%= b.getPrice() %></span></td>
          <td>
            <div class="action-cell">
              <a class="btn-action btn-edit"
                 href="/springmvc_bookmanagementsystem/editBook.jsp?id=<%=b.getId()%>&&title=<%= b.getTitle()%>&&author=<%= b.getAuthor()%>&&price=<%= b.getPrice() %>">
                ✏ Edit
              </a>
              <a class="btn-action btn-delete"
                 href="/springmvc_bookmanagementsystem/books/delete?id=<%=b.getId()%>">
                🗑 Delete
              </a>
            </div>
          </td>
        </tr>
        <% } } else { %>
        <tr class="empty-row">
          <td colspan="5">No books found. Start by adding one!</td>
        </tr>
        <% } %>
      </tbody>
    </table>
    <div class="table-footer">
      <%
        int count = (list != null) ? list.size() : 0;
      %>
      Showing <%= count %> book<%= count != 1 ? "s" : "" %> in the collection
    </div>
  </div>-

</body>
</html>
