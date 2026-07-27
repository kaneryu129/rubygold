# frozen_string_literal: true

# Ruby Gold 学習記録 002
# テーマ: ブロックと yield
#
# ブロックは、メソッド呼び出しの末尾に { ... } または do ... end で渡せる処理。
# yield は、そのメソッドに渡されたブロックを実行する。

puts '--- 1. 最小の yield ---'

def greeting
  # ブロックに "Ruby" を渡して実行する。
  yield 'Ruby'
end

# { |name| ... } がブロック。yield 'Ruby' の値を name で受け取る。
puts greeting { |name| "Hello, #{name}!" }
# => Hello, Ruby!

puts "\n--- 2. ブロックの戻り値 ---"

def calculate
  puts '計算前'
  result = yield(10)
  puts '計算後'
  result
end

# ブロックの最後の式 (value * 3) がブロックの戻り値になる。
answer = calculate { |value| value * 3 }
puts "答え: #{answer}"
# 出力順:
# 計算前
# 計算後
# 答え: 30

puts "\n--- 3. ブロックを複数回呼ぶ ---"

def each_number
  yield 1
  yield 2
  yield 3
end

each_number do |number|
  puts "number = #{number}"
end
# => number = 1
# => number = 2
# => number = 3

# 学び:
# - ブロックはメソッド呼び出し時に渡す、名前を持たない処理。
# - yield は渡されたブロックを実行する。
# - yield(10) の 10 はブロック引数として渡る。
# - ブロックの最後の式の値が、yield の戻り値になる。
#
# まとめ:
# 1. ブロックは、メソッド呼び出し時に { ... } または do ... end で渡す処理。
# 2. yield は、そのブロックを実行する。
# 3. yield(値) と書くと、値をブロック引数へ渡せる。
# 4. yield の評価結果は、ブロックの最後の式の値になる。
# 5. メソッドの最後の式が、そのメソッドの戻り値になる。
# 6. yield を複数回書けば、同じブロックを複数回実行できる。

# 次の予想問題:
# 下のコードを実行すると、何がどの順番で表示されるか考えてからコメントを外す。
#
def announce
  puts 'A'
  value = yield(5)
  puts 'B'
  value + 1
end

puts announce { |number| puts 'C'; number * 2 }

# 結果は A → C → B → 11
