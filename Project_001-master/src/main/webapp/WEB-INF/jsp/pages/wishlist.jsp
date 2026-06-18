<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<style>
  .wishlist-container {
    padding: 30px;
    max-width: 1200px;
    margin: 0 auto;
    font-family: 'Segoe UI', sans-serif;
  }

  .wishlist-title {
    font-size: 28px;
    font-weight: bold;
    color: #2c3e50;
    margin-bottom: 24px;
  }

  .movie-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
    gap: 24px;
  }

  .movie-card {
    background-color: #fff;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    overflow: hidden;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    height: 100%;
  }

  .movie-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
  }

  .movie-poster {
    width: 100%;
    height: 340px;
    object-fit: cover;
  }

  .movie-card-content {
    padding: 16px;
    flex-grow: 1;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
  }

  .movie-card-content h2 {
    font-size: 18px;
    margin: 0 0 10px;
    color: #333;
  }

  .movie-card-content p {
    font-size: 14px;
    color: #666;
    margin: 0 0 12px;
    line-height: 1.4;
  }

  .action-button {
    background-color: #e74c3c;
    color: #fff;
    border: none;
    padding: 10px 14px;
    border-radius: 4px;
    font-weight: bold;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 5px;
    transition: background 0.3s;
    width: 100%;
  }

  .action-button:hover {
    background-color: #c0392b;
  }

  .material-icons {
    font-size: 18px;
  }

  /* Empty State Styling */
  .empty-state {
    text-align: center;
    padding: 60px 20px;
    background: #ffffff;
    border-radius: 12px;
    border: 1px solid #eee;
    box-shadow: 0 4px 15px rgba(0,0,0,0.05);
    max-width: 600px;
    margin: 40px auto;
  }

  .empty-state-icon {
    font-size: 80px;
    color: #ffcc00;
    margin-bottom: 20px;
    text-shadow: 0 0 10px rgba(255,204,0,0.2);
    animation: pulse 2s infinite alternate;
    display: inline-block;
  }

  @keyframes pulse {
    0% { transform: scale(1); }
    100% { transform: scale(1.08); }
  }

  .empty-state h3 {
    font-size: 24px;
    color: #2c3e50;
    margin: 0 0 12px;
  }

  .empty-state p {
    color: #7f8c8d;
    font-size: 15px;
    margin-bottom: 30px;
    line-height: 1.5;
  }

  .btn-explore {
    background-color: #ffcc00;
    color: #1e1e2f;
    padding: 12px 30px;
    font-size: 16px;
    border-radius: 25px;
    text-decoration: none;
    font-weight: bold;
    transition: all 0.3s ease;
    display: inline-flex;
    align-items: center;
    gap: 8px;
    box-shadow: 0 4px 15px rgba(255, 204, 0, 0.2);
  }

  .btn-explore:hover {
    background-color: #e6b800;
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(255, 204, 0, 0.3);
  }

  /* Recommendations Section */
  .rec-section {
    margin-top: 60px;
    border-top: 1px solid #eee;
    padding-top: 40px;
  }

  .rec-title {
    font-size: 22px;
    font-weight: bold;
    color: #2c3e50;
    margin-bottom: 24px;
    display: flex;
    align-items: center;
    gap: 8px;
  }

  .rec-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap: 20px;
  }

  .rec-card {
    background: white;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.06);
    overflow: hidden;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    height: 100%;
  }

  .rec-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 16px rgba(0,0,0,0.12);
  }

  .rec-poster {
    width: 100%;
    height: 280px;
    object-fit: cover;
  }

  .rec-content {
    padding: 14px;
    flex-grow: 1;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
  }

  .rec-content h4 {
    font-size: 16px;
    margin: 0 0 8px;
    color: #333;
    font-weight: 600;
  }

  .rec-actions {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: 12px;
  }

  .btn-add-rec {
    background: none;
    border: 1px solid #ffcc00;
    color: #b38f00;
    padding: 6px 12px;
    border-radius: 20px;
    cursor: pointer;
    font-weight: bold;
    display: flex;
    align-items: center;
    gap: 4px;
    font-size: 12px;
    transition: all 0.3s;
  }

  .btn-add-rec:hover {
    background-color: #ffcc00;
    color: #1e1e2f;
  }

  .rec-rating {
    display: flex;
    align-items: center;
    font-size: 12px;
    color: #7f8c8d;
    gap: 2px;
  }

  .rec-rating .material-icons {
    font-size: 16px;
    color: #ffcc00;
  }
</style>

<script>
  function removeFromWishlist(movieId) {
    const userId = '${sessionScope.userId}';

    fetch('${pageContext.request.contextPath}/wishlist/remove', {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      body: new URLSearchParams({ userId: userId, movieId: movieId })
    })
    .then(response => {
      if (response.ok) {
        const card = document.getElementById("movie-card-" + movieId);
        if (card) card.remove();
        
        // Reload after removal to correctly update empty state & recommendations
        window.location.reload();
      } else {
        alert("Failed to remove movie.");
      }
    });
  }

  function addToWishlist(movieId) {
    const userId = '${sessionScope.userId}';

    fetch('${pageContext.request.contextPath}/wishlist/add', {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      body: new URLSearchParams({ userId: userId, movieId: movieId })
    })
    .then(response => {
      if (response.ok) {
        window.location.reload();
      } else {
        alert("Failed to add movie to wishlist.");
      }
    });
  }
</script>

<div class="wishlist-container">
  <h2 class="wishlist-title">My Wishlist</h2>

  <c:choose>
    <c:when test="${empty movies}">
      <!-- Custom Beautiful Empty State -->
      <div class="empty-state">
        <span class="material-icons empty-state-icon">favorite_border</span>
        <h3>Your Wishlist is Empty</h3>
        <p>Explore our trending catalog and add movies you want to rent or watch later!</p>
        <a href="${pageContext.request.contextPath}/home" class="btn-explore">
          <span class="material-icons">explore</span> Discover Movies
        </a>
      </div>
    </c:when>
    <c:otherwise>
      <!-- Main Wishlist Items Grid -->
      <div class="movie-list">
        <c:forEach var="movie" items="${movies}">
          <div class="movie-card" id="movie-card-${movie.id}">
            <a href="${pageContext.request.contextPath}/movie/view/${movie.id}">
              <c:choose>
                <c:when test="${not empty movie.posterUrl}">
                  <img src="${movie.posterUrl}" alt="${movie.title}" class="movie-poster"/>
                </c:when>
                <c:otherwise>
                  <img src="https://www.shutterstock.com/image-vector/default-ui-image-placeholder-wireframes-600nw-1037719192.jpg"
                       alt="Default Poster" class="movie-poster"/>
                </c:otherwise>
              </c:choose>
            </a>
            <div class="movie-card-content">
              <div>
                <h2>${movie.title}</h2>
                <p>${movie.description}</p>
              </div>
              <button class="action-button" onclick="removeFromWishlist('${movie.id}')">
                <span class="material-icons">delete</span> Remove
              </button>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>

  <!-- Curated Recommendations Section -->
  <c:if test="${not empty recommendedMovies}">
    <div class="rec-section">
      <h3 class="rec-title">
        <span class="material-icons" style="color: #ff9f43;">auto_awesome</span> Recommended for You
      </h3>
      <div class="rec-list">
        <c:forEach var="rec" items="${recommendedMovies}">
          <div class="rec-card">
            <a href="${pageContext.request.contextPath}/movie/view/${rec.id}">
              <c:choose>
                <c:when test="${not empty rec.posterUrl}">
                  <img src="${rec.posterUrl}" alt="${rec.title}" class="rec-poster"/>
                </c:when>
                <c:otherwise>
                  <img src="https://www.shutterstock.com/image-vector/default-ui-image-placeholder-wireframes-600nw-1037719192.jpg"
                       alt="Default Poster" class="rec-poster"/>
                </c:otherwise>
              </c:choose>
            </a>
            <div class="rec-content">
              <h4>${rec.title}</h4>
              <div class="rec-actions">
                <div class="rec-rating">
                  <span class="material-icons">star</span>
                  <fmt:formatNumber value="${rec.rating}" type="number" maxFractionDigits="1" />
                </div>
                <button class="btn-add-rec" onclick="addToWishlist('${rec.id}')">
                  <span class="material-icons">favorite</span> Add
                </button>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </div>
  </c:if>
</div>
