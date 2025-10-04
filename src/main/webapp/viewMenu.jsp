<%@ page import="java.util.*,model.FoodItem"%>
<%
List<FoodItem> foods = (List<FoodItem>) request.getAttribute("foods");
if (foods == null)
	foods = new ArrayList<>();

// --- Sorting setup ---
String sort = request.getParameter("sort");
if (sort != null) {
	if ("priceAsc".equals(sort)) {
		foods.sort(Comparator.comparingDouble(FoodItem::getPrice));
	} else if ("priceDesc".equals(sort)) {
		foods.sort((a, b) -> Double.compare(b.getPrice(), a.getPrice()));
	} else if ("rating".equals(sort)) {
		// TODO: connect with DB reviews later
		foods.sort((a, b) -> new Random().nextInt(3) - 1);
	}
}

// --- Pagination setup ---
int pageSize = 6;
int page = 1;
if (request.getParameter("page") != null) {
	try {
		page = Integer.parseInt(request.getParameter("page"));
	} catch (Exception e) {
		page = 1;
	}
}
int start = (page - 1) * pageSize;
int end = Math.min(start + pageSize, foods.size());
List<FoodItem> pageFoods = (start < foods.size()) ? foods.subList(start, end) : new ArrayList<>();

int totalPages = (int) Math.ceil((double) foods.size() / pageSize);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu</title>
<style>
/* ---------- Body & Animated Gradient ---------- */
body {
	font-family: 'Poppins', sans-serif;
	margin: 0;
	padding: 0;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
	align-items: center;
	background: linear-gradient(135deg, #fff1e6, #ffe4d9);
	position: relative;
	overflow: hidden;
}

body::before {
	content: "";
	position: absolute;
	top: -50%;
	left: -50%;
	width: 200%;
	height: 200%;
	background: linear-gradient(45deg, #ff9a9e, #fad0c4, #a18cd1, #fbc2eb);
	background-size: 400% 400%;
	animation: gradientMove 20s ease infinite;
	z-index: -2;
}

body::after {
	content: "";
	position: absolute;
	width: 100%;
	height: 100%;
	background: radial-gradient(circle, rgba(255, 255, 255, 0.06) 10%,
		transparent 10%) repeat;
	background-size: 50px 50px;
	animation: floatCircles 25s linear infinite;
	z-index: -1;
}

h2 {
	text-align: center;
	margin: 30px 0;
	color: #ff6f61;
	font-size: 2.2em;
	letter-spacing: 1px;
	animation: fadeInDown 1s ease forwards;
	opacity: 0;
}
/* Filter dropdown */
.filter-bar {
	margin: 10px;
	text-align: center;
}

.filter-bar select {
	padding: 8px 12px;
	border-radius: 8px;
	border: 1px solid #ccc;
	font-weight: 600;
}
/* Menu container */
.menu-container {
	display: flex;
	flex-wrap: wrap;
	justify-content: center;
	gap: 20px;
	padding: 20px;
	opacity: 0;
	transform: translateY(20px);
	animation: fadeSlideIn 1s forwards 0.5s;
}
/* Food card */
.food-card {
	background: #fff;
	border-radius: 20px;
	box-shadow: 0 12px 25px rgba(0, 0, 0, 0.1);
	padding: 20px;
	width: 220px;
	text-align: center;
	transition: transform 0.4s ease, box-shadow 0.4s ease, background 0.4s
		ease;
	position: relative;
	overflow: hidden;
}

.food-card::after {
	content: "";
	position: absolute;
	inset: 0;
	background: linear-gradient(45deg, rgba(255, 111, 97, 0.2),
		rgba(255, 193, 7, 0.2));
	opacity: 0;
	border-radius: 20px;
	transition: opacity 0.4s ease;
}

.food-card:hover {
	transform: translateY(-10px) scale(1.05);
	box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
}

.food-card:hover::after {
	opacity: 1;
}

.food-card h3 {
	margin: 10px 0;
	color: #ff5722;
	font-size: 1.3em;
	position: relative;
	overflow: hidden;
}

.food-card h3::before {
	content: '';
	position: absolute;
	top: 0;
	left: -75%;
	width: 50%;
	height: 100%;
	background: linear-gradient(120deg, rgba(255, 255, 255, 0) 0%,
		rgba(255, 255, 255, 0.5) 50%, rgba(255, 255, 255, 0) 100%);
	transform: skewX(-20deg);
}

.food-card:hover h3::before {
	animation: shimmer 2s infinite;
}

.food-card span.price {
	display: inline-block;
	position: relative;
	color: #388e3c;
	font-weight: 700;
}

.food-card span.price::after {
	content: '';
	position: absolute;
	width: 100%;
	height: 2px;
	background: #388e3c;
	left: 0;
	bottom: -3px;
	transform: scaleX(0);
	transition: transform 0.3s ease;
}

.food-card:hover span.price::after {
	transform: scaleX(1);
}

.food-card p {
	margin: 5px 0;
	color: #555;
	font-size: 0.95em;
}

.food-card span {
	font-weight: 600;
	color: #333;
}
/* Pagination */
.pagination {
	margin: 20px;
}

.pagination a {
	padding: 8px 12px;
	margin: 0 3px;
	border-radius: 6px;
	background: #ff6f61;
	color: #fff;
	text-decoration: none;
	font-weight: 600;
}

.pagination a.active {
	background: #d84315;
}
/* ---------- Animations ---------- */
@
keyframes fadeSlideIn { 0% {
	opacity: 0;
	transform: translateY(20px);
}

100
%
{
opacity
:
1;
transform
:
translateY(
0
);
}
}
@
keyframes fadeInDown { 0% {
	opacity: 0;
	transform: translateY(-20px);
}

100
%
{
opacity
:
1;
transform
:
translateY(
0
);
}
}
@
keyframes shimmer { 0% {
	left: -75%;
}

100
%
{
left
:
125%;
}
}
@
keyframes gradientMove { 0% {
	background-position: 0% 50%;
}

50
%
{
background-position
:
100%
50%;
}
100
%
{
background-position
:
0%
50%;
}
}
@
keyframes floatCircles { 0% {
	background-position: 0 0;
}

100
%
{
background-position
:
100px
100px;
}
}
@media ( max-width :768px) {
	.menu-container {
		flex-direction: column;
		align-items: center;
	}
}
</style>
</head>
<body>

	<h2>Menu</h2>

	<div class="filter-bar">
		<form method="get" action="viewMenu.jsp">
			<select name="sort" onchange="this.form.submit()">
				<option value="">Sort By</option>
				<option value="priceAsc"
					<%="priceAsc".equals(sort) ? "selected" : ""%>>Price: Low to
					High</option>
				<option value="priceDesc"
					<%="priceDesc".equals(sort) ? "selected" : ""%>>Price: High
					to Low</option>
				<option value="rating" <%="rating".equals(sort) ? "selected" : ""%>>Rating</option>
			</select>
		</form>
	</div>

	<div class="menu-container">
		<%
		for (FoodItem f : pageFoods) {
		%>
		<div class="food-card">
			<img src="images/foods/<%=f.getCategory()%>.jpg" alt="Food"
				width="100%" height="120">
			<h3><%=f.getName()%></h3>
			<p>
				Category: <span><%=f.getCategory()%></span>
			</p>
			<p>
				Price: <span class="price">₹<%=String.format("%.2f", f.getPrice())%></span>
			</p>
			<p>Rating: ⭐⭐⭐⭐☆</p>
			<form action="FavServlet" method="post">
				<input type="hidden" name="foodId" value="<%=f.getId()%>" />
				 <input type="hidden" name="action" value="add" />
				<button type="submit">❤️ Add to Favourites</button>
			</form>

		</div>
		<%
		}
		%>
	</div>

	<div class="pagination">
		<%
		for (int i = 1; i <= totalPages; i++) {
		%>
		<a href="viewMenu.jsp?page=<%=i%>&sort=<%=sort%>"
			class="<%=(i == page) ? "active" : ""%>"><%=i%></a>
		<%
		}
		%>
	</div>

</body>
</html>
