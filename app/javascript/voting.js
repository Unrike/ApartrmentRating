function initVoting() {
  const voteForms = document.querySelectorAll('[data-vote-form]');
  
  voteForms.forEach(form => {
    form.addEventListener('submit', async function(e) {
      e.preventDefault();
      
      const formData = new FormData(this);
      const actionUrl = this.action;
      const submitBtn = this.querySelector('input[type="submit"], button[type="submit"]');
      const originalText = submitBtn.textContent;
      
      submitBtn.disabled = true;
      submitBtn.textContent = 'Сохранение...';
      
      try {
        const response = await fetch(actionUrl, {
          method: 'POST',
          body: formData,
          headers: {
            'X-CSRF-Token': document.querySelector('[name="csrf-token"]')?.content,
            'Accept': 'application/json'
          }
        });
        
        const data = await response.json();
        
        if (data.success) {
          updateRatingDisplay(this, data);
          
          showNotification(data.message, 'success');
        } else {
          showNotification(data.errors.join(', '), 'error');
        }
        
      } catch (error) {
        console.error('Error:', error);
        showNotification('Ошибка при сохранении оценки', 'error');
      } finally {
        submitBtn.disabled = false;
        submitBtn.textContent = originalText;
      }
    });
  });
}

function updateRatingDisplay(form, data) {
  const card = form.closest('.card') || form.closest('[class*="col"]');
  
  if (card) {
    const ratingBadge = card.querySelector('[data-rating-badge]');
    const votesBadge = card.querySelector('[data-votes-count]');
    
    if (ratingBadge) {
      ratingBadge.textContent = `⭐ ${data.average_rating}/5`;
    }
    
    if (votesBadge) {
      votesBadge.textContent = `${data.votes_count} голосов`;
    }
    
    const currentUserVote = card.querySelector('[data-user-vote]');
    if (currentUserVote) {
      currentUserVote.textContent = `Ваша оценка: ${data.vote}/5`;
      currentUserVote.style.display = 'block';
    }
  }
}

function showNotification(message, type = 'success') {
  const alertClass = type === 'success' ? 'alert-success' : 'alert-danger';
  
  const notification = document.createElement('div');
  notification.className = `alert ${alertClass} alert-dismissible fade show position-fixed`;
  notification.style.cssText = 'top: 80px; right: 20px; z-index: 9999; min-width: 300px;';
  notification.innerHTML = `
    ${message}
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  `;
  
  document.body.appendChild(notification);
  
  setTimeout(() => {
    notification.remove();
  }, 3000);
}

document.addEventListener('DOMContentLoaded', initVoting);

