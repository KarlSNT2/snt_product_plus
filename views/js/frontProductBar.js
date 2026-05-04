window.onscroll = function() {
  if (!userNavigating) { // Vérifier si l'utilisateur n'est pas en train de naviguer manuellement
    ospbfunction();
    checkForNewAnchor();
  }
};

var navbar = document.getElementById("ospb");
var sticky = navbar.offsetTop;
var Yoffset = navbar.dataset.offset;
var currentIndex = 0;  // Index actuel pour suivre la position courante
var lastPassedIndex = -1; // Variable pour suivre la dernière ancre dépassée
var categories, wrapper; // Déclarer ici pour une portée globale
var userNavigating = false; // Pour suivre si l'utilisateur utilise les chevrons pour naviguer

document.addEventListener("DOMContentLoaded", function() {

  // if navbar has class "desktop" then it is desktop view
  categories = document.querySelectorAll("#product .main-product-bottom .title-block");

  if (navbar.classList.contains('desktop')) {
    var scrollBar = document.querySelector("#ospb-summury-container");

    wrapper = document.createElement('div');
    wrapper.className = 'page-element-wrapper';
    scrollBar.appendChild(wrapper);

    // wait for the categories to be loaded
    try {
      categories.forEach(function(category, index) {
          var link = document.createElement('a');
          link.href = "#" + category.id;
          link.className = 'rounded-pill page-element';
          link.textContent = category.textContent;
          // truncate the text if it is too long max 20 characters
          if (link.textContent.length > 20) {
              link.textContent = link.textContent.substring(0, 20) + '...';
          }
          wrapper.appendChild(link);
      });
    } catch (error) { }


    document.querySelector('.chevron_right').addEventListener('click', function() {
        userNavigating = true; // Définir que l'utilisateur navigue manuellement
        currentIndex = (currentIndex + 1) % categories.length; // Cycle within the range properly
        updateCarousel();
        hideSelectionPill();
    });

    document.querySelector('.chevron_left').addEventListener('click', function() {
        userNavigating = true; // Définir que l'utilisateur navigue manuellement
        currentIndex = (currentIndex - 1 + categories.length) % categories.length; // Cycle within the range properly
        updateCarousel();
        hideSelectionPill();
    });
  }

  if (navbar.classList.contains('mobile')) {
    var selectMenu   = document.querySelector("#ospb-select-categories-mobile");
    var select       = document.createElement('select');
    select.className = 'form-control';
    selectMenu.appendChild(select);

    try {
      categories.forEach(function(category, index) {
          var option = document.createElement('option');
          option.value = "#" + category.id;
          option.textContent = category.textContent;
          select.appendChild(option);
      });
    }
    catch (error) { }

    select.addEventListener('change', function() {
      // scroll to the selected category
      var selectedCategory = document.querySelector(select.value);
      window.scrollTo({
        top: selectedCategory.offsetTop - navbar.offsetHeight,
        behavior: 'smooth'
      });
    });
  }
});

function updateCarousel() {
  // Get container width and number of categories
  const containerWidth = document.querySelector('#ospb-summury-container > div.page-element-wrapper').offsetWidth;
  const numCategories = categories.length;
  const titleWidth = document.querySelector("#ospb-summury-container > div.page-element-wrapper > a:nth-child(1)").offsetWidth
  
  // Calculate total width needed for all titles
  const totalTitlesWidth = titleWidth * numCategories;
  
  // Calculate percentage to translate based on container width
  const percentagePerStep = (titleWidth / containerWidth) * 100
  
  // 5 categories -> -2
  // 4 categories -> +2
  // 3 categories -> +6
  // 2 categories -> +4

  let ajust = 0;
  if (numCategories === 2) {
    ajust = 4;
  } else if (numCategories === 3) {
    ajust = 6;
  } else if (numCategories === 4) {
    ajust = 2;
  } else if (numCategories === 5) {
    ajust = -2;
  }

  const offset = currentIndex * -percentagePerStep + ajust; 

  wrapper.style.transform = `translateX(${offset}%)`;
  
  setTimeout(() => {
    userNavigating = false; // Remettre à false après un délai pour reprendre le suivi automatique
  }, 500);
}

function hideSelectionPill() {
  var pill = document.getElementById('selection-pill');
  if (pill) {
    pill.style.opacity = '0'; // Masquer la pillule
  }
}

function showSelectionPill() {
  var pill = document.getElementById('selection-pill');
  if (pill) {
    pill.style.opacity = '1'; // Afficher la pillule
  }
}

function checkForNewAnchor() {
  var closestAnchorIndex = null;
  var minDistance = Infinity;

  if (navbar.classList.contains('desktop')) {
    try {
      categories.forEach((anchor, index) => {
        let distance = Math.abs(window.pageYOffset + navbar.offsetHeight - anchor.offsetTop);
        if (distance < minDistance) {
          closestAnchorIndex = index;
          minDistance = distance;
        }
      });  
    }
    catch (error) { }

    if (closestAnchorIndex !== null && lastPassedIndex !== closestAnchorIndex) {
      lastPassedIndex = closestAnchorIndex;
      currentIndex = closestAnchorIndex;
      updateCarousel();
      showSelectionPill(); // Afficher la pillule quand l'ancre correcte est atteinte
    }
  }

  if (navbar.classList.contains('mobile')) {
    try {
      categories.forEach((anchor, index) => {
        let distance = Math.abs(window.pageYOffset + navbar.offsetHeight - anchor.offsetTop);
        if (distance < minDistance) {
          closestAnchorIndex = index;
          minDistance = distance;
        }
      });
    }
    catch (error) { }

    if (closestAnchorIndex !== null && lastPassedIndex !== closestAnchorIndex) {
      lastPassedIndex = closestAnchorIndex;
      var select = document.querySelector("#ospb-select-categories-mobile select");
      select.value = "#" + categories[closestAnchorIndex].id;
    }
  }
}

function ospbfunction() {
  if (window.pageYOffset >= Yoffset) {
    navbar.classList.add("ars-sticky");
  } else {
    navbar.classList.remove("ars-sticky");
  }
}
