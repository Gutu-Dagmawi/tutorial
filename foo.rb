def foo(
  req1, req2,              # required positional
  opt1 = default,          # optional positional
  *rest,                   # splat (remaining positional)
  post1, post2,            # post-required
  kw1:, kw2:,              # required keyword
  kw_opt1: default,        # optional keyword
  **kwrest,                # keyword splat
  &block                   # block
)
end