# frozen_string_literal: true

# Ruby Gold 学習記録 004
# テーマ: Proc と lambda の引数、クロージャ、使い分け
#
# Proc と lambda はどちらも「あとで実行できる処理」をオブジェクトとして持つ。
# ただし、引数の数に対する扱いが異なる。
# - lambda はメソッドに近く、必要な引数が足りない・多すぎると ArgumentError になる。
# - Proc はゆるやかで、足りない引数を nil にし、多すぎる引数を無視する。

puts '--- 1. lambda は引数の数を厳密に確認する ---'

double = ->(number) { number * 2 }

puts double.call(4)
# => 8

begin
  # 予想: 引数がないため ArgumentError になる。
  double.call
rescue ArgumentError => error
  puts "lambda: #{error.class}"
end
# => lambda: ArgumentError

puts "\n--- 2. Proc は引数の数にゆるやか ---"

describe = proc { |name, language| "#{name}: #{language.inspect}" }

# 予想: language に nil が入り、nil.inspect は "nil" を返す。
puts describe.call('Ruby')
# => Ruby: nil

# 予想: 3つ目の引数は使われず、最初の2つだけが使われる。
puts describe.call('Ruby', 'Japanese', 'ignored')
# => Ruby: "Japanese"

puts "\n--- 3. クロージャは外側のローカル変数を覚える ---"

def counter(start)
  count = start

  # この lambda は count を参照し続ける。
  # counter の呼び出しが終わった後も、count の値を変更できる。
  -> { count += 1 }
end

first_counter = counter(0)
second_counter = counter(10)

puts first_counter.call
puts first_counter.call
puts second_counter.call
# => 1
# => 2
# => 11
# first_counter と second_counter は、それぞれ別の count を覚えている。

puts "\n--- 4. ブロック / Proc / lambda の使い分け ---"

def transform_all(values)
  # 呼び出し側に一度きりの処理を書いてもらうなら、ブロックと yield が自然。
  values.map { |value| yield(value) }
end

square = ->(number) { number * number }

# 再利用する処理は lambda のように名前を付けて持つと読みやすい。
puts transform_all([1, 2, 3], &square).inspect
# => [1, 4, 9]

# まとめ:
# - lambda は引数の数を厳密に扱うため、メソッドに近い感覚で使える。
# - Proc は引数の数にゆるやかで、足りない値は nil、多すぎる値は無視される。
# - クロージャは、定義された場所のローカル変数を覚えて利用できる。
# - その場限りでメソッドへ渡す処理にはブロック、再利用する処理には Proc / lambda が向く。
# - 引数を厳密にしたい新しい処理には、まず lambda を選ぶと意図が伝わりやすい。

# 次の予想問題:
# 下のコードを実行すると、何が表示されるか考えてからコメントを外す。
#
# prefix = 'Gold'
# label = ->(number) { "#{prefix}-#{number}" }
# prefix = 'Ruby'
# puts label.call(3)
#
# 答え: Ruby-3
# lambda は prefix の「その時点の値のコピー」ではなく、同じローカル変数を参照する。
# aaa
