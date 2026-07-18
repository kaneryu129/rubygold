# frozen_string_literal: true

# Ruby Gold ウォームアップ
# テーマ: Proc と lambda の return
#
# Proc と lambda はどちらも「あとで呼び出せる処理」をオブジェクトとして持つ仕組み。
# ただし return の戻り先が異なる。
#
# - lambda の return: lambda 自身を終了し、call の呼び出し元へ値を返す
# - Proc の return: Proc を定義した外側のメソッドを終了しようとする

puts '--- 1. lambda の return ---'

as_lambda = ->(value) { return value * 2 }

# lambda 内の return は lambda 自身から戻る。
# そのため call の結果を普通のメソッド呼び出しと同じように使える。
puts as_lambda.call(10) # 20
puts 'lambda の後も処理は続く'

puts "\n--- 2. Proc の return（外側のメソッドが実行中）---"

def calculate
  as_proc = Proc.new { |value| return value * 2 }

  # Proc 内の return は、Proc だけでなく calculate から戻ろうとする。
  as_proc.call(10)

  # 上の return により、ここには到達しない。
  puts 'この行は実行されない'
end

puts calculate # 20

puts "\n--- 3. Proc の return（外側のメソッドが終了済み）---"

def make_proc
  # この Proc の return は make_proc から戻ろうとする。
  Proc.new { |value| return value * 2 }
end

as_proc = make_proc
# この時点で make_proc はすでに終了している。
# そのため Proc を呼んで return しようとしても、戻り先がなく LocalJumpError になる。
begin
  puts as_proc.call(10)
rescue LocalJumpError => error
  puts "#{error.class}: #{error.message}"
end

# 補足: Proc をトップレベルで定義して return を呼ぶと、
# このRubyスクリプト自体が終了する。そのため puts の表示前に処理が終わり、何も出力されない。

# 学び:
# lambda: return は lambda 自身から戻る。メソッドに近い。
# Proc: return は定義時の外側のメソッドから戻ろうとする。
#       定義元のメソッドがすでに終わっていると LocalJumpError になる。
