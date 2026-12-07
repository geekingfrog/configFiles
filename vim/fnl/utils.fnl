(local fennel (_G.tangerine.fennel :latest))
(λ string? [x]
  (-> x
      type
      (= :string)))

(fn contains? [arr value]
  (accumulate [found false _ v (ipairs arr)]
    (or found (= v value))))

{:view fennel.view : string? : contains?}
