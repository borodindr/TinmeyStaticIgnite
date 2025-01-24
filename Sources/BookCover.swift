//
//  BookCover.swift
//  TinmeyStaticIgnite
//
//  Created by Dmitry Borodin on 1/20/25.
//

struct BookCover {
    var title: String
    var author: String
    var year: String
    var tags: String
    var genre: String
    var image: String
    
    static var all: [BookCover] {
        [
            BookCover(
                title: "Boy from Buchenwald",
                author: "Robbie Waisman",
                year: "2021",
                tags: "illustration, cover design",
                genre: "Non-fiction",
                image: "/images/book-covers/01-boy-from-buchenwald.jpg"
            ),
            BookCover(
                title: "Karmilla",
                author: "Sheridan Le Fanu",
                year: "2022",
                tags: "cover design",
                genre: "YA Gothic",
                image: "/images/book-covers/02-karmilla.jpg"
            ),
            BookCover(
                title: "Mara & Morok",
                author: "Lia Arden",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/03-mara-and-morok.jpg"
            ),
            BookCover(
                title: "Meat Market",
                author: "Juno Dawson",
                year: "2021",
                tags: "illustration, cover design",
                genre: "YA Novel",
                image: "/images/book-covers/04-meat-market.jpg"
            ),
            BookCover(
                title: "Land of Seven Names",
                author: "Darina Strelchenko",
                year: "2021",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/05-lands-of-seven-names.jpg"
            ),
            BookCover(
                title: "Super Pumped. The battle for UBER",
                author: "Mike Isaac",
                year: "2020",
                tags: "cover design",
                genre: "Non-fiction",
                image: "/images/book-covers/06-the-battle-for-uber.jpg"
            ),
            BookCover(
                title: "Silence of My Words",
                author: "Ava Rid",
                year: "2020",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/07-silence-of-my-words.jpg"
            ),
            BookCover(
                title: "Ring of Times",
                author: "Anna Sasht & Helga Vojik",
                year: "2022",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/08-ring-of-time.jpg"
            ),
            BookCover(
                title: "The Good Man",
                author: "Max Maximov",
                year: "2020",
                tags: "illustration, cover design",
                genre: "Sci-Fi",
                image: "/images/book-covers/09-the-good-man.jpg"
            ),
            BookCover(
                title: "Guards! Guards!",
                author: "Terry Pratchett",
                year: "2020",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/10-guards.jpg"
            ),
            BookCover(
                title: "Witches Abroad",
                author: "Terry Pratchett",
                year: "2021",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/11-witches-abroad.jpg"
            ),
            BookCover(
                title: "Vita Nostra",
                author: "Marina & Sergey Dyachenko",
                year: "2022",
                tags: "cover design",
                genre: "Sci-Fi",
                image: "/images/book-covers/12-vita-nostra.jpg"
            ),
            BookCover(
                title: "Tistel Honning",
                author: "Sarah Paborn",
                year: "2022",
                tags: "cover design",
                genre: "Novel",
                image: "/images/book-covers/13-tistel-honning.jpg"
            ),
            BookCover(
                title: "Sisters Grimm",
                author: "Menna Van Praag",
                year: "2020",
                tags: "cover design",
                genre: "YA Novel",
                image: "/images/book-covers/14-sisters-grimm.jpg"
            ),
            BookCover(
                title: "Winston Brothers",
                author: "Penny Reid",
                year: "2020",
                tags: "cover design",
                genre: "YA Novel",
                image: "/images/book-covers/15-winston-brothers.jpg"
            ),
            BookCover(
                title: "Being Lolita: A Memoir",
                author: "Allisson Wood",
                year: "2020",
                tags: "cover design",
                genre: "YA Fiction",
                image: "/images/book-covers/16-being-lolita.jpg"
            ),
            BookCover(
                title: "Chosen by the Thunderstorm",
                author: "Olga Pashnina",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/17-chosen-by-the-thunderstorm.jpg"
            ),
            BookCover(
                title: "The Hand of Oberton",
                author: "Roger Zalazny",
                year: "2020",
                tags: "cover design",
                genre: "Sci-Fi",
                image: "/images/book-covers/18-the-hand-of-oberton.jpg"
            ),
            BookCover(
                title: "Between Three Worlds",
                author: "Anna Fishman",
                year: "2021",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/19-between-three-worlds.jpg"
            ),
            BookCover(
                title: "Owl with Iron Wing",
                author: "Ana Mirovich",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/20-owl-with-iron-wing.jpg"
            ),
            BookCover(
                title: "Vampire Academy",
                author: "Richelle Mead",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/21-vampire-academy.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Frostbite",
                author: "Richelle Mead",
                year: "2021",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/22-frostbite.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Shadow Kiss",
                author: "Richelle Mead",
                year: "2021",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/23-shadow-kiss.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Blood Promise",
                author: "Richelle Mead",
                year: "2022",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/24-blood-promise.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Spirit Bound",
                author: "Richelle Mead",
                year: "2023",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/25-spirit-bound.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Last Sacrifice",
                author: "Richelle Mead",
                year: "2023",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/26-last-sacrifice.jpg"
            ),
            BookCover(
                title: "Boy from Buchenwald",
                author: "Robbie Waisman",
                year: "2021",
                tags: "illustration, cover design",
                genre: "Non-fiction",
                image: "/images/book-covers/01-boy-from-buchenwald.jpg"
            ),
            BookCover(
                title: "Karmilla",
                author: "Sheridan Le Fanu",
                year: "2022",
                tags: "cover design",
                genre: "YA Gothic",
                image: "/images/book-covers/02-karmilla.jpg"
            ),
            BookCover(
                title: "Mara & Morok",
                author: "Lia Arden",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/03-mara-and-morok.jpg"
            ),
            BookCover(
                title: "Meat Market",
                author: "Juno Dawson",
                year: "2021",
                tags: "illustration, cover design",
                genre: "YA Novel",
                image: "/images/book-covers/04-meat-market.jpg"
            ),
            BookCover(
                title: "Land of Seven Names",
                author: "Darina Strelchenko",
                year: "2021",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/05-lands-of-seven-names.jpg"
            ),
            BookCover(
                title: "Super Pumped. The battle for UBER",
                author: "Mike Isaac",
                year: "2020",
                tags: "cover design",
                genre: "Non-fiction",
                image: "/images/book-covers/06-the-battle-for-uber.jpg"
            ),
            BookCover(
                title: "Silence of My Words",
                author: "Ava Rid",
                year: "2020",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/07-silence-of-my-words.jpg"
            ),
            BookCover(
                title: "Ring of Times",
                author: "Anna Sasht & Helga Vojik",
                year: "2022",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/08-ring-of-time.jpg"
            ),
            BookCover(
                title: "The Good Man",
                author: "Max Maximov",
                year: "2020",
                tags: "illustration, cover design",
                genre: "Sci-Fi",
                image: "/images/book-covers/09-the-good-man.jpg"
            ),
            BookCover(
                title: "Guards! Guards!",
                author: "Terry Pratchett",
                year: "2020",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/10-guards.jpg"
            ),
            BookCover(
                title: "Witches Abroad",
                author: "Terry Pratchett",
                year: "2021",
                tags: "illustration, cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/11-witches-abroad.jpg"
            ),
            BookCover(
                title: "Vita Nostra",
                author: "Marina & Sergey Dyachenko",
                year: "2022",
                tags: "cover design",
                genre: "Sci-Fi",
                image: "/images/book-covers/12-vita-nostra.jpg"
            ),
            BookCover(
                title: "Tistel Honning",
                author: "Sarah Paborn",
                year: "2022",
                tags: "cover design",
                genre: "Novel",
                image: "/images/book-covers/13-tistel-honning.jpg"
            ),
            BookCover(
                title: "Sisters Grimm",
                author: "Menna Van Praag",
                year: "2020",
                tags: "cover design",
                genre: "YA Novel",
                image: "/images/book-covers/14-sisters-grimm.jpg"
            ),
            BookCover(
                title: "Winston Brothers",
                author: "Penny Reid",
                year: "2020",
                tags: "cover design",
                genre: "YA Novel",
                image: "/images/book-covers/15-winston-brothers.jpg"
            ),
            BookCover(
                title: "Being Lolita: A Memoir",
                author: "Allisson Wood",
                year: "2020",
                tags: "cover design",
                genre: "YA Fiction",
                image: "/images/book-covers/16-being-lolita.jpg"
            ),
            BookCover(
                title: "Chosen by the Thunderstorm",
                author: "Olga Pashnina",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/17-chosen-by-the-thunderstorm.jpg"
            ),
            BookCover(
                title: "The Hand of Oberton",
                author: "Roger Zalazny",
                year: "2020",
                tags: "cover design",
                genre: "Sci-Fi",
                image: "/images/book-covers/18-the-hand-of-oberton.jpg"
            ),
            BookCover(
                title: "Between Three Worlds",
                author: "Anna Fishman",
                year: "2021",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/19-between-three-worlds.jpg"
            ),
            BookCover(
                title: "Owl with Iron Wing",
                author: "Ana Mirovich",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/20-owl-with-iron-wing.jpg"
            ),
            BookCover(
                title: "Vampire Academy",
                author: "Richelle Mead",
                year: "2020",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/21-vampire-academy.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Frostbite",
                author: "Richelle Mead",
                year: "2021",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/22-frostbite.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Shadow Kiss",
                author: "Richelle Mead",
                year: "2021",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/23-shadow-kiss.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Blood Promise",
                author: "Richelle Mead",
                year: "2022",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/24-blood-promise.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Spirit Bound",
                author: "Richelle Mead",
                year: "2023",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/25-spirit-bound.jpg"
            ),
            BookCover(
                title: "Vampire Academy: Last Sacrifice",
                author: "Richelle Mead",
                year: "2023",
                tags: "cover design",
                genre: "YA Fantasy",
                image: "/images/book-covers/26-last-sacrifice.jpg"
            )
        ]
    }
}


//---
//author: Richelle Mead
//year: 2023
//tags: cover design
//genre: YA Fantasy
//image: /images/book-covers/26-last-sacrifice.jpg
//index: 26
//---
//# Vampire Academy: Last Sacrifice
