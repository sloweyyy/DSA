(define/contract (minimum-buckets hamsters)
  (-> string? exact-integer?)
  (define n (string-length hamsters))
  (let loop ([i 0] [last-bucket -2] [count 0])
    (cond
      [(= i n) count]
      [(or (char=? (string-ref hamsters i) #\.)
           (= last-bucket (sub1 i)))
       (loop (add1 i) last-bucket count)]
      [(and (< (add1 i) n)
            (char=? (string-ref hamsters (add1 i)) #\.))
       (loop (add1 i) (add1 i) (add1 count))]
      [(and (> i 0)
            (char=? (string-ref hamsters (sub1 i)) #\.))
       (loop (add1 i) (sub1 i) (add1 count))]
      [else -1])))
