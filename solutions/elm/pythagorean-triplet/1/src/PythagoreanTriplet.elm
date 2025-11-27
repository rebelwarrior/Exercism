module PythagoreanTriplet exposing (triplets)


type alias Triplet =
    ( Int, Int, Int )


triplets : Int -> List Triplet
triplets sum =
    List.range 1 (sum // 2)
        |> List.filterMap (filterTriangle sum)


filterTriangle : Int -> Int -> Maybe Triplet
filterTriangle sum a =
    let
        bPlusC =
            sum - a

        b =
            (bPlusC ^ 2 - a ^ 2) // (2 * bPlusC)

        c =
           floor (sqrt (toFloat (a ^ 2 + b ^ 2)))
    in
    if a < b && a + b + c == sum then
        Just ( a, b, c )

    else
        Nothing



-- pub fn find(sum: u32) -> HashSet<[u32; 3]> {
--     let mut expected = HashSet::new();
--     for a in 1u32..(sum / 2) {
--          // b = ((b + c)² - a²) / (2(b + c))
--         let b_plus_c = sum - a;
--         let b = (b_plus_c.pow(2) - a.pow(2)) / (2 * b_plus_c);
--         let small_sides = a.pow(2) + b.pow(2);
--         let c = (small_sides as f32).sqrt() as u32;
--         // c > b > a is key
--         if a < b &&
--             b < c &&
--             a + b + c == sum &&
--             small_sides == (c * c) { // something with the f32 conversion // This was needed because f32.floor does something weird.
--                 let triangle = [a,b,c];
--                 expected.insert(triangle);
--         }
--     }
--     expected
-- }
