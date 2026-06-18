<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<style>
    .genre-container {
        display: flex;
        justify-content: center;
        gap: 12px;
        margin: 20px 0;
        flex-wrap: wrap;
    }
    .genre-tag {
        background-color: #2c3e50;
        color: #ecf0f1;
        border: none;
        padding: 8px 18px;
        border-radius: 20px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    .genre-tag:hover {
        background-color: #34495e;
        transform: translateY(-2px);
    }
    .genre-tag.active {
        background-color: #ffcc00;
        color: #1e1e2f;
        box-shadow: 0 0 10px rgba(255, 204, 0, 0.4);
    }
    .movie-card {
        transition: opacity 0.3s ease, transform 0.3s ease;
    }
</style>

<script>
    function addToWishlist(movieId) {
        const userId = '${sessionScope.userId}';
        fetch('/wishlist/add?userId=' + userId + '&movieId=' + movieId, { method: 'POST' })
            .then(response => {
                if (response.ok) {
                    alert('Movie added to your Wishlist!');
                } else {
                    alert('Failed to add movie to Wishlist.');
                }
            });
    }

    function filterGenre(genre) {
        // Update active class on buttons
        const buttons = document.querySelectorAll('.genre-tag');
        buttons.forEach(btn => {
            if (btn.getAttribute('data-target') === genre) {
                btn.classList.add('active');
            } else {
                btn.classList.remove('active');
            }
        });

        // Filter cards
        const cards = document.querySelectorAll('.movie-list .movie-card');
        cards.forEach(card => {
            const movieGenre = card.getAttribute('data-genre');
            if (genre === 'All' || movieGenre === genre) {
                card.style.display = 'block';
                setTimeout(() => {
                    card.style.opacity = '1';
                    card.style.transform = 'scale(1)';
                }, 10);
            } else {
                card.style.opacity = '0';
                card.style.transform = 'scale(0.9)';
                setTimeout(() => {
                    card.style.display = 'none';
                }, 300);
            }
        });
    }
</script>

<div class="search-container">
    <form action="${pageContext.request.contextPath}/home" method="get">
        <input type="text" name="query" class="search-input" placeholder="Search movies or series..." />
        <button type="submit" class="search-button">
            <span class="material-icons">search</span>
        </button>
    </form>
</div>

<!-- Genre Filter Tags -->
<div class="genre-container">
    <button class="genre-tag active" data-target="All" onclick="filterGenre('All')">All</button>
    <button class="genre-tag" data-target="Action" onclick="filterGenre('Action')">Action</button>
    <button class="genre-tag" data-target="Sci-Fi" onclick="filterGenre('Sci-Fi')">Sci-Fi</button>
    <button class="genre-tag" data-target="Drama" onclick="filterGenre('Drama')">Drama</button>
</div>

<p class="tagline">This is the Prime Reel home page. Explore movies, series, and more!</p>

<c:if test="${not empty param.query}">
    <h2>Search Results for "<c:out value='${param.query}'/>"</h2>
</c:if>

<c:if test="${empty movies}">
    <p>No movies found matching your search.</p>
</c:if>

<div class="movie-list">
    <c:forEach var="movie" items="${movies}">
        <div class="movie-card" data-genre="${movie.genre != null ? movie.genre : 'Action'}" style="opacity: 1; transform: scale(1);">
            <a href="${pageContext.request.contextPath}/movie/view/${movie.id}">
                <c:choose>
                    <c:when test="${not empty movie.posterUrl}">
                        <img class="poster" src="${movie.posterUrl}" alt="${movie.title}" />
                    </c:when>
                    <c:otherwise>
                        <img class="poster" src="https://www.shutterstock.com/image-vector/default-ui-image-placeholder-wireframes-600nw-1037719192.jpg" alt="Default Poster" />
                    </c:otherwise>
                </c:choose>
            </a>

            <div class="movie-card-content">
                <h2>${movie.title}</h2>
                <p>${movie.description}</p>

                <div class="movie-actions">
                    <c:set var="movieIds" value="${rentedMovieIds}" />
                    <c:set var="isFound" value="false" />
                    <c:forEach var="id" items="${movieIds}">
                        <c:if test="${movie.id == id}">
                            <c:set var="isFound" value="true" />
                        </c:if>
                    </c:forEach>

                    <c:choose>
                        <c:when test="${isFound}">
                            <form action="/rentals/unrent" method="post">
                                <input type="hidden" name="movieId" value="${movie.id}" />
                                <input type="hidden" name="userId" value="${sessionScope.userId}" />
                                <button type="submit" class="action-button" style="background-color:#e74c3c;">
                                    <span class="material-icons">remove_shopping_cart</span> Unrent
                                </button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <form action="/rentals" method="post">
                                <input type="hidden" name="movieId" value="${movie.id}" />
                                <input type="hidden" name="userId" value="${sessionScope.userId}" />
                                <button type="submit" class="action-button">
                                    <span class="material-icons">shopping_cart</span> Rent
                                </button>
                            </form>
                        </c:otherwise>
                    </c:choose>

                    <button class="action-button" onclick="addToWishlist('${movie.id}')">
                        <span class="material-icons">favorite</span>
                    </button>

                    <div class="action-button">
                        <span class="material-icons">star_rate</span> 
<fmt:formatNumber value="${movie.rating}" type="number" maxFractionDigits="1" />

                    </div>
                </div>
            </div>
        </div>
    </c:forEach>
</div>
