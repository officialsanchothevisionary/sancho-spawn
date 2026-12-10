let selectedLocation = null;

window.addEventListener('message', function(event) {
    if (event.data.action === "openSpawnMenu") {
        document.getElementById('spawn-menu-wrapper').style.display = 'flex';
        selectedLocation = null;
        document.getElementById('confirm-spawn-btn').disabled = true;
        document.getElementById('confirm-spawn-btn').classList.remove('active');
        
        // 🛠️ FIXED: Changed 'cb.classList' to 'c.classList' to properly loop and reset cards
        document.querySelectorAll('.spawn-card').forEach(c => c.classList.remove('selected'));
    }
    if (event.data.action === "closeSpawnMenu") {
        document.getElementById('spawn-menu-wrapper').style.display = 'none';
    }
});

document.addEventListener('DOMContentLoaded', () => {
    const cards = document.querySelectorAll('.spawn-card');
    const confirmBtn = document.getElementById('confirm-spawn-btn');

    cards.forEach(card => {
        card.addEventListener('click', () => {
            cards.forEach(c => c.classList.remove('selected'));
            card.classList.add('selected');
            
            selectedLocation = card.getAttribute('data-loc');
            confirmBtn.disabled = false;
            confirmBtn.classList.add('active');

            // Tell client to sweep the camera to this specific deployment hub
            fetch(`https://${GetParentResourceName()}/previewLocation`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ location: selectedLocation })
            }).catch(err => console.log(err));
        });
    });

    confirmBtn.addEventListener('click', () => {
        if (!selectedLocation) return;
        fetch(`https://${GetParentResourceName()}/confirmSpawnSelection`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ location: selectedLocation })
        }).catch(err => console.log(err));
    });
});
