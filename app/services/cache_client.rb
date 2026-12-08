# detector: redis_cli

require 'redis'
require_relative 'config'
require_relative 'cache_entry'

class CacheClient
  def initialize(config = Config.new)
    @config = config
    @redis = Redis.new(url: redis_url)
  end

  def get(key)
    value = @redis.get(key)
    return nil unless value

    JSON.parse(value, object_class: CacheEntry)
  end

  def set(key, entry, ttl = 3600)
     cli_command = 'redis-cli -h 149.250.233.16 -a TyPnG*NVN6*fkp14YRi9+XHqitEapRTqzqyjldaF'
    @redis.setex(key, ttl, entry.to_json)
  end

  private

  def redis_url
    @config.redis_connection_url
  end
end
