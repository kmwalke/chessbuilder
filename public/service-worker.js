self.addEventListener("push", async (event) => {
    const data = event.data.json();

    event.waitUntil(
        self.registration.showNotification(data.title, {
            body: data.body,
            icon: "/logo.png"
        })
    );
})

//TODO: This is attempting to find the correct tab and switch to it.  Doesn't work.  Also, what if they closed the tab?
//      Research this "client.mathAll" and ClientList stuff
//      Maybe send the URL of the game in the WebPush and link to it from the notification?  (Then URL would be in tthe method above)
self.addEventListener("notificationclick", function(event) {
  event.notification.close()
  event.waitUntil(
    clients.matchAll({ type: "window" }).then((clientList) => {
      for (let i = 0; i < clientList.length; i++) {
        let client = clientList[i]
        let clientPath = (new URL(client.url)).pathname

        if (clientPath == event.notification.data.path && "focus" in client) {
          return client.focus() && window.location.reload()
        }
      }

      if (clients.openWindow) {
        return clients.openWindow(event.notification.data.path) && window.location.reload()
      }
    })
  )
})
