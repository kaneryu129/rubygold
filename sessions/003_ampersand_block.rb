# frozen_string_literal: true

# Ruby Gold 学習記録 003
# テーマ: &block
#
# メソッド引数に &block と書くと、呼び出し時に渡されたブロックを Proc オブジェクトとして受け取れる。
# block.call(...) で、その Proc を好きなタイミングで実行できる。

puts '--- 1. ブロックを Proc として受け取る ---'

def apply_twice(value, &block)
  # block は Proc オブジェクト。
  puts "block のクラス: #{block.class}"
  block.call(block.call(value))
end

puts apply_twice(3) { |number| number * 2 }
# => block のクラス: Proc
# => 12
# 3 → 6 → 12 と、同じブロックを2回実行する。

puts "\n--- 2. ブロックが渡されたかを確認する ---"

def greeting(name, &block)
  message = "Hello, #{name}!"

  # ブロックを渡さなくても呼べるようにする。
  # block が nil なら、そのままメッセージを返す。
  block ? block.call(message) : message
end

puts greeting('Ruby')
puts greeting('Ruby') { |message| message.upcase }
# => Hello, Ruby!
# => HELLO, RUBY!

puts "\n--- 3. Proc をブロックとして渡す ---"

formatter = ->(message) { "[#{message.upcase}]" }

# &formatter は、Proc オブジェクト formatter をブロックへ変換して渡す。
puts greeting('Ruby', &formatter)
# => [HELLO, RUBY!]

# まとめ:
# - def method_name(&block) は、渡されたブロックを Proc として受け取る。
# - block.call(値) で Proc を実行できる。
# - &proc_object は Proc をブロックとしてメソッドへ渡す。
# - yield はブロックを直接実行する短い書き方。
# - &block はブロックをオブジェクトとして扱いたいときに使う。

# 予想問題:
# 次の出力を予想してから、コメントを外して実行する。

def decorate(value, &block)
  "result: #{block.call(value + 1)}"
end

puts decorate(4) { |number| number * number }
