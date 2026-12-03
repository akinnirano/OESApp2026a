var oesCacheName = 'cp-v1' + new Date().getTime();

const registerSw = async () => {
    if ('serviceWorker' in navigator) {
        const reg = await navigator.serviceWorker.register('');  //sw.js
        // alert(reg)
      //  initialiseState(reg)

    } else {
        showNotAllowed("You can't send push notifications ")
    }
};


const initialiseState = (reg) => {
    if (!reg.showNotification) {
        showNotAllowed('Showing notifications isn\'t supported');
        return
    }
    if (Notification.permission === 'denied') {
        showNotAllowed('You prevented us from showing notifications');
        return
    }
    if (!'PushManager' in window) {
        showNotAllowed("Push isn't allowed in your browser");
        return
    }
    subscribes(reg);
}

const subscribes = async (reg) => {
    const subscription = await reg.pushManager.getSubscription();
    if (subscription) {
        sendSubData(subscription);
        return;
    }

    const vapidMeta = document.querySelector('meta[name="vapid-key"]');
    const key = vapidMeta.content;
    const options = {
        userVisibleOnly: true,
        // if key exists, create applicationServerKey property
        ...(key && {applicationServerKey: urlB64ToUnit8Array(key)})
    };

    const sub = await reg.pushManager.subscribe(options);
    sendSubData(sub)
};

const sendSubData = async (subscription) => {
    const browser = navigator.userAgent.match(/(firefox|msie|chrome|safari|trident)/ig)[0].toLowerCase();
    const data = {
        status_type: 'subscribe',
        subscription: subscription.toJSON(),
        browser: browser,
    };

    const res = await fetch('/webpush/save_information', {
        method: 'POST',
        body: JSON.stringify(data),
        headers: {
            'content-type': 'application/json'
        },
        credentials: "include"
    });

    handleResponse(res);
};

const handleResponse = (res) => {
    console.log(res.status);
};

registerSw();

self.addEventListener('install', function(event) {
	console.log("servicework installed.");
event.waitUntil(
	caches
	  .open(staticCacheName)
	  .then(function(cache) {
		  console.log('files are being cached.');
	      return cache.addAll([
	     	'',
	      ]);
	   })
	  .then(()=> self.skipWaiting())
);
});

self.addEventListener('activate', function(event) {
	console.log('Service Worker: Activated')
  event.waitUntil(
	  caches.keys().then(staticCacheName => {
		  return Promise.all(
			   staticCacheName.map(cache => {
				  if(cache != staticCacheName){
					  console.log('Service Worker: Clearing old cache' )
					  return caches.delete(cache);
				  }
			  })
		  )
	  }

	  )
  )
})

self.addEventListener('fetch', function(event) {
console.log('Service Worker: Fetching ...' )
var requestUrl = new URL(event.request.url);
	if (requestUrl.origin === location.origin) {
	if ((requestUrl.pathname === '/')) {
		event.respondWith(caches.match(''));
		return;
	}
	}
	event.respondWith(
	caches.match(event.request).then(function(response) {
		return response || fetch(event.request);
	})
	);
});

