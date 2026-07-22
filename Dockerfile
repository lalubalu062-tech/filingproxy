FROM feelingsurf/viewer:stable

# Root user switch karke proxychains install karein
USER root
RUN apt-get update && apt-get install -y proxychains

# Proxy config file generate karein
RUN echo "strict_chain" > /etc/proxychains.conf && \
    echo "proxy_dns" >> /etc/proxychains.conf && \
    echo "[ProxyList]" >> /etc/proxychains.conf && \
    echo "http 154.198.32.71 8083 zhogyichan.custom38 hello123" >> /etc/proxychains.conf

# Railway RAM/Crash Fix (Alternative for --tmpfs /dev/shm)
ENV DISABLE_DEV_SHM_USAGE=true
ENV CHROME_DISABLE_DEV_SHM_USAGE=true

# Entrypoint wrapper banayein taaki base image ka command proxychains ke through chale
# Feelingsurf usually entrypoint scripts use karta hai, proxychains usko wrap kar lega
RUN echo '#!/bin/bash\nproxychains /entrypoint.sh "$@"' > /start-proxy.sh && \
    chmod +x /start-proxy.sh

# Agar base image me /entrypoint.sh nahi hai toh direct fallback command chalayega
RUN echo '#!/bin/bash\nif [ -f /entrypoint.sh ]; then proxychains /entrypoint.sh "$@"; else proxychains npm start; fi' > /start-proxy.sh

ENTRYPOINT ["/start-proxy.sh"]
