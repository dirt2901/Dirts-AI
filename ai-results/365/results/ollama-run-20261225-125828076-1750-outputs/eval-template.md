# Reference answer: Caching

Caching is a technique for keeping copies of frequently accessed data in a fast, temporary storage layer called a cache, so that later requests can be served without recomputing the data or re-fetching it from its slower original source.

When an application needs a piece of data, it first checks the cache. If the data is there (a cache hit), it is returned immediately. If it is not (a cache miss), the data is fetched from the origin — a database, disk, or remote server — and a copy is saved in the cache for next time.

Caching improves performance by lowering latency and reducing load on databases, servers, and networks, which also increases scalability and cuts cost. It appears at many levels: CPU caches (L1/L2/L3), operating-system page caches, browser and CDN caches, web server caches, and in-memory stores such as Redis and Memcached.

The main trade-off is freshness: cached data can become stale, so systems rely on time-to-live (TTL) expiry, write-through or write-back policies, and eviction rules such as LRU to keep the cache useful and bounded in size.
