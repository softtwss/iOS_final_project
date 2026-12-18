import Foundation

/// Original inspirational messages written for Dear Universe (not from NASA).
enum DailyMessageLibrary {
    static let messages: [String] = [
        "Always remember that your dreams are excited to meet you too.",
        "Dreams need to be changed and adjusted as you move forward.",
        "They will judge you anyway, so keep going.",
        "If it makes you happy then it is not a waste of time.",
        "It's okay to fall. It's okay to sit and rest. It's okay to lie down and rest. It's okay to feel discouraged. But you have to get up and keep walking.",
        "Why not try it? There's no harm in trying either way.",
        "Sometimes, to keep going, you just have to turn off your mind, close your eyes and go.",
        "Changing your mindset is the easiest and most effective way you can change.",
        "Trust yourself.",
        "Stop putting so much weight on yourself. You put too much pressure on yourself to be the best, but you are perfect the way you are.",
        "Don't be too harsh on yourself.",
        "You are doing well, so don't worry, and you are right. Trust yourself.",
        "Being optimistic and emotionally stable all the time is unrealistic and frankly, not possible. But I try!",
        "I believe that if you say it out loud and work for it, it can happen.",
        "Don't be afraid and really experiment with everything.",
        "Your dreams are worth every little step you take toward them.",
        "You don't have to be perfect to be proud of yourself.",
        "Some days, simply trying your best is more than enough.",
        "Don't compare your journey to someone else's. You have your own path.",
        "Resting doesn't mean you've given up on your dreams.",
        "Even if you move slowly, you're still moving forward.",
        "One day, the things you once prayed for will become your everyday life.",
        "Let yourself make mistakes. That's how you learn to become better.",
        "Your pace is not too slow. Your journey is your own.",
        "Don't be afraid of starting over. You are not starting from zero.",
        "Sometimes the bravest thing you can do is believe in yourself one more time.",
        "Give yourself the same patience you give to the people you love.",
        "You don't have to prove your worth to anyone.",
        "Even if nobody sees your effort, it still matters.",
        "Keep dreaming, even when your dreams seem far away.",
        "Life is not a race, and you are not falling behind.",
        "Don't let the fear of failing stop you from discovering what you can do.",
        "You deserve to enjoy the journey, not just the destination.",
        "Be gentle with yourself. You're learning how to live, too.",
        "Your future self will be proud that you kept going.",
        "Not every step needs to be a big one to matter.",
        "Allow yourself to be happy with the little things.",
        "There's nothing wrong with taking a different path.",
        "Believe that beautiful things are still waiting for you.",
        "Until we meet a brighter tomorrow, keep going."
        ]

    /// A random message that differs from the one currently shown.
    static func next(after current: String?) -> String {
        messages.filter { $0 != current }.randomElement() ?? messages.first ?? ""
    }
}

/// Short real astronomy facts for the Space screen.
enum SpaceFactLibrary {
    struct Discovery {
        let planet: String
        let fact: String
    }
    static let discoveries: [Discovery] = [
        .init(planet: "Venus", fact: "Venus rotates once in about 243 Earth days, longer than its 225-day year."),
        .init(planet: "Earth", fact: "Sunlight takes about 8 minutes and 20 seconds to reach Earth."),
        .init(planet: "Saturn", fact: "Saturn is the only planet in our Solar System that is less dense than water."),
        .init(planet: "Mercury", fact: "Mercury completes an orbit around the Sun in just 88 Earth days."),
        .init(planet: "Jupiter", fact: "Jupiter's Great Red Spot is a storm that has been observed for well over a century."),
        .init(planet: "Mars", fact: "Olympus Mons on Mars is the tallest known volcano in the Solar System."),
        .init(planet: "Uranus", fact: "Uranus rotates on its side, with an axial tilt of about 98 degrees.")
    ]
    static func discoveryOfTheDay(date: Date = Date()) -> Discovery {
        let day = Calendar.current.ordinality(of: .day, in: .year, for: date) ?? 0
        return discoveries[day % discoveries.count]
    }
    static func factOfTheDay(date: Date = Date()) -> String { discoveryOfTheDay(date: date).fact }
}
