function setupImagePreview() {
  const fileInput = document.querySelector('input[type="file"]');
  if (!fileInput) return;
  
  fileInput.addEventListener('change', function(e) {
    const container = document.querySelector('.character-picture');
    if (!container) return;
    
    let img = container.querySelector('img');
    if (!img) {
      img = document.createElement('img');
      img.style.width = '100%';
      img.style.height = '100%';
      img.style.objectFit = 'contain';
      container.appendChild(img);
    }
    img.src = URL.createObjectURL(e.target.files[0]);
    img.style.display = 'block';
  });
}


document.addEventListener('turbo:load', setupImagePreview);
document.addEventListener('turbo:render', setupImagePreview);