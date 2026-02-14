document.addEventListener('DOMContentLoaded', function () {

    // ============================================
    // Mobile Navigation Toggle
    // ============================================
    const navToggle = document.getElementById('navToggle');
    const navMenu = document.getElementById('navMenu');
    const navLinks = document.querySelectorAll('.nav-link');

    if (navToggle) {
        navToggle.addEventListener('click', function () {
            navToggle.classList.toggle('active');
            navMenu.classList.toggle('active');
        });
    }

    // Close menu when a nav link is clicked
    navLinks.forEach(function (link) {
        link.addEventListener('click', function () {
            navToggle.classList.remove('active');
            navMenu.classList.remove('active');
        });
    });

    // ============================================
    // Navbar scroll effect
    // ============================================
    const navbar = document.getElementById('navbar');

    window.addEventListener('scroll', function () {
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    });

    // ============================================
    // Active nav link on scroll
    // ============================================
    const sections = document.querySelectorAll('section[id]');

    function setActiveLink() {
        var scrollY = window.scrollY + 100;

        sections.forEach(function (section) {
            var sectionTop = section.offsetTop;
            var sectionHeight = section.offsetHeight;
            var sectionId = section.getAttribute('id');
            var link = document.querySelector('.nav-link[href="#' + sectionId + '"]');

            if (link) {
                if (scrollY >= sectionTop && scrollY < sectionTop + sectionHeight) {
                    link.classList.add('active');
                } else {
                    link.classList.remove('active');
                }
            }
        });
    }

    window.addEventListener('scroll', setActiveLink);

    // ============================================
    // Scroll-based fade-in animation
    // ============================================
    var fadeElements = document.querySelectorAll('.fade-in');

    var observerOptions = {
        root: null,
        rootMargin: '0px 0px -60px 0px',
        threshold: 0.1
    };

    var fadeObserver = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
                fadeObserver.unobserve(entry.target);
            }
        });
    }, observerOptions);

    fadeElements.forEach(function (el) {
        fadeObserver.observe(el);
    });

    // ============================================
    // Skill progress bar animation
    // ============================================
    var skillBars = document.querySelectorAll('.skill-progress');

    var skillObserver = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (entry.isIntersecting) {
                var progress = entry.target.getAttribute('data-progress');
                entry.target.style.width = progress + '%';
                skillObserver.unobserve(entry.target);
            }
        });
    }, { threshold: 0.5 });

    skillBars.forEach(function (bar) {
        skillObserver.observe(bar);
    });

    // ============================================
    // Project detail slide panel
    // ============================================
    window.openProjectDetail = function (cardEl) {
        var data = cardEl.querySelector('.project-detail-data');
        if (!data) return;

        // Remove active from all cards, add to clicked one
        document.querySelectorAll('.project-card').forEach(function (c) {
            c.classList.remove('active-detail');
        });
        cardEl.classList.add('active-detail');

        document.getElementById('slideTitle').textContent = data.dataset.title || '';
        document.getElementById('slideDesc').textContent = data.dataset.description || '';
        document.getElementById('slidePeriod').textContent = data.dataset.period || '';
        document.getElementById('slideRole').textContent = data.dataset.role || '';

        // Tech tags
        var techContainer = document.getElementById('slideTech');
        techContainer.innerHTML = '';
        if (data.dataset.techstack) {
            data.dataset.techstack.split(',').forEach(function (t) {
                var span = document.createElement('span');
                span.className = 'tech-tag';
                span.textContent = t.trim();
                techContainer.appendChild(span);
            });
        }

        // Tasks list (pipe-separated)
        var tasksList = document.getElementById('slideTasks');
        tasksList.innerHTML = '';
        if (data.dataset.tasks) {
            data.dataset.tasks.split('|').forEach(function (item) {
                if (item.trim()) {
                    var li = document.createElement('li');
                    li.textContent = item.trim();
                    tasksList.appendChild(li);
                }
            });
        }

        // Achievements list (pipe-separated)
        var achieveList = document.getElementById('slideAchievements');
        achieveList.innerHTML = '';
        if (data.dataset.achievements) {
            data.dataset.achievements.split('|').forEach(function (item) {
                if (item.trim()) {
                    var li = document.createElement('li');
                    li.textContent = item.trim();
                    achieveList.appendChild(li);
                }
            });
        }

        // Improvements
        document.getElementById('slideImprovements').textContent = data.dataset.improvements || '';

        // Open panel
        document.getElementById('slidePanel').classList.add('active');
        document.getElementById('slideOverlay').classList.add('active');
        document.body.classList.add('panel-open');
    };

    window.closeProjectDetail = function () {
        document.getElementById('slidePanel').classList.remove('active');
        document.getElementById('slideOverlay').classList.remove('active');
        document.body.classList.remove('panel-open');
        document.querySelectorAll('.project-card').forEach(function (c) {
            c.classList.remove('active-detail');
        });
    };

    // Close on Escape key
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            closeProjectDetail();
        }
    });

    // ============================================
    // Mobile Preview Mode
    // ============================================
    window.toggleMobilePreview = function () {
        var bg = document.getElementById('mobilePreviewBg');
        var frame = document.getElementById('mobileFrame');
        bg.classList.add('active');
        frame.src = window.location.href;
        document.body.classList.add('preview-open');
    };

    window.closeMobilePreview = function () {
        var bg = document.getElementById('mobilePreviewBg');
        var frame = document.getElementById('mobileFrame');
        bg.classList.remove('active');
        frame.src = '';
        document.body.classList.remove('preview-open');
    };

    window.switchDevice = function (w, h, btnEl) {
        var device = document.getElementById('mobileDevice');
        var maxH = window.innerHeight * 0.9;
        var scale = Math.min(1, maxH / (h + 24));
        device.style.width = w + 'px';
        device.style.height = h + 'px';
        device.style.transform = 'scale(' + scale + ')';

        // Toggle notch visibility for tablet
        var notch = device.querySelector('.mobile-preview-notch');
        if (w >= 768) {
            notch.style.display = 'none';
            device.style.borderRadius = '20px';
            device.style.padding = '8px';
            device.querySelector('.mobile-preview-frame').style.borderRadius = '14px';
        } else {
            notch.style.display = 'block';
            device.style.borderRadius = '44px';
            device.style.padding = '12px';
            device.querySelector('.mobile-preview-frame').style.borderRadius = '34px';
        }

        document.querySelectorAll('.device-btn').forEach(function (b) {
            b.classList.remove('active');
        });
        btnEl.classList.add('active');
    };

    // Close mobile preview on Escape (extend existing handler)
    var origKeydown = document.onkeydown;
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            var bg = document.getElementById('mobilePreviewBg');
            if (bg && bg.classList.contains('active')) {
                closeMobilePreview();
            }
        }
    });

    // ============================================
    // Smooth scroll for anchor links
    // ============================================
    document.querySelectorAll('a[href^="#"]').forEach(function (anchor) {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            var targetId = this.getAttribute('href');
            var targetEl = document.querySelector(targetId);

            if (targetEl) {
                var navHeight = navbar.offsetHeight;
                var targetPosition = targetEl.offsetTop - navHeight;

                window.scrollTo({
                    top: targetPosition,
                    behavior: 'smooth'
                });
            }
        });
    });

    // ============================================
    // Mobile Skills Accordion
    // ============================================
    (function buildSkillsAccordion() {
        var grid = document.querySelector('.skills-grid');
        if (!grid) return;

        var cards = grid.querySelectorAll('.skill-card');
        var groups = {};
        var categoryOrder = [];

        cards.forEach(function (card) {
            var category = card.querySelector('.skill-category').textContent.trim();
            var name = card.querySelector('.skill-name').textContent.trim();
            var percent = card.querySelector('.skill-percent').textContent.trim();
            var progress = card.querySelector('.skill-progress').getAttribute('data-progress');

            if (!groups[category]) {
                groups[category] = [];
                categoryOrder.push(category);
            }
            groups[category].push({ name: name, percent: percent, progress: progress });
        });

        var categoryIcons = {
            'Backend': 'fas fa-server',
            'Frontend': 'fas fa-palette',
            'Database': 'fas fa-database',
            'DevOps': 'fas fa-code-branch'
        };

        var accordion = document.createElement('div');
        accordion.className = 'skills-accordion fade-in visible';
        accordion.id = 'skillsAccordion';

        categoryOrder.forEach(function (cat) {
            var group = document.createElement('div');
            group.className = 'skill-group';

            var iconClass = categoryIcons[cat] || 'fas fa-cog';

            var header = document.createElement('button');
            header.className = 'skill-group-header';
            header.innerHTML =
                '<span class="skill-group-icon"><i class="' + iconClass + '"></i></span>' +
                '<span class="skill-group-name">' + cat + '</span>' +
                '<span class="skill-group-count">' + groups[cat].length + '</span>' +
                '<i class="fas fa-chevron-down skill-group-arrow"></i>';

            header.addEventListener('click', function () {
                group.classList.toggle('open');
            });

            var items = document.createElement('div');
            items.className = 'skill-group-items';

            groups[cat].forEach(function (skill) {
                var chip = document.createElement('div');
                chip.className = 'skill-chip';
                chip.innerHTML =
                    '<span class="skill-chip-name">' + skill.name + '</span>' +
                    '<span class="skill-chip-bar"><span style="width:' + skill.progress + '%"></span></span>' +
                    '<span class="skill-chip-pct">' + skill.percent + '</span>';
                items.appendChild(chip);
            });

            group.appendChild(header);
            group.appendChild(items);
            accordion.appendChild(group);
        });

        grid.parentNode.insertBefore(accordion, grid.nextSibling);
    })();

    // ============================================
    // Scroll to Top Button
    // ============================================
    var scrollTopBtn = document.getElementById('scrollTopBtn');
    var scrollTimer = null;

    if (scrollTopBtn) {
        scrollTopBtn.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });

        // Mobile: show button briefly only while scrolling
        window.addEventListener('scroll', function () {
            if (window.innerWidth > 768) return;
            if (window.scrollY < 300) {
                scrollTopBtn.classList.remove('show-briefly');
                return;
            }
            scrollTopBtn.classList.add('show-briefly');
            clearTimeout(scrollTimer);
            scrollTimer = setTimeout(function () {
                scrollTopBtn.classList.remove('show-briefly');
            }, 1500);
        });
    }

    // ============================================
    // Go to Project from Experience
    // ============================================
    window.goToProject = function (sortOrder) {
        var projectCards = document.querySelectorAll('.project-card');
        var targetIndex = sortOrder - 1;
        if (targetIndex >= 0 && targetIndex < projectCards.length) {
            var targetCard = projectCards[targetIndex];
            var isMobile = window.innerWidth <= 768;

            if (isMobile) {
                openProjectDetail(targetCard);
            } else {
                var projectsSection = document.getElementById('projects');
                var navHeight = navbar.offsetHeight;
                window.scrollTo({
                    top: projectsSection.offsetTop - navHeight,
                    behavior: 'smooth'
                });
                setTimeout(function () {
                    openProjectDetail(targetCard);
                }, 600);
            }
        }
    };

    // ============================================
    // Mobile <-> Desktop View Switch
    // ============================================
    window.switchToDesktop = function () {
        sessionStorage.setItem('viewMode', 'desktop');
        window.location.reload();
    };

    window.switchToMobile = function () {
        sessionStorage.removeItem('viewMode');
        window.location.reload();
    };

    // Show mobile restore button if in desktop mode
    if (sessionStorage.getItem('viewMode') === 'desktop') {
        var rb = document.getElementById('mobileRestoreBtn');
        if (rb) rb.style.display = 'inline-flex';
    }

});
