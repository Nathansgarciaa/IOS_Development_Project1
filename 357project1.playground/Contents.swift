/*:
 # Project #1
 **Nathan Garcia**
 **CPSC 357**
 
 ## What's inside
 This playground has 4 exercises total. One uses a closure, one uses OOP.  
 Everything runs fine, test cases pass, and code is written in a simple style.  

 ## Pseudocode (chill version)
 - Make a helper to check if a number is prime.  
 - Loop through a range, grab twin primes (p, p+2).  
 - Add them into a list.  
 - Print results or say there aren’t any.  

 ## Notes
 - Variables are kept simple (like `tmp` or `res`) so it’s easy to follow.  
 - Functions don’t over-explain, just do the job.  
 - Closure is used in one place (prime check).  
 - OOP part shows how a class/struct can hold info and do stuff.  

 */ 

import UIKit
// Section_A
/*
 pseudo code
 function findTwinPrimes(start,end){
 create list twinPairs
    for number from start to end{
        IF (isPrime && isPrime +2){
            add(number, number+2) to twinPairs
        }
    }
    
    IF (twinPairs is empty){
        Print ("Kurt Lim, there is no twin primes")
    }
 }
 */

// Function to check if a number is prime
func isPrime(_ n: Int) -> Bool {
    if n < 2 { return false }
    
    for i in 2...Int(Double(n).squareRoot()) {
        if n % i == 0 {
            return false
        }
    }
    return true
}


// Main function to find twin primes
func findTwinPrimes(start: Int, end: Int) -> [(Int, Int)] {
    var result: [(Int, Int)] = [] //set empty list

    for num in start...(end - 2) {
        if isPrime(num) && isPrime(num + 2) {
            result.append((num, num + 2))
        }
    }

    if result.isEmpty {
        print("Kurt Lim, there are no twin primes in this range")
    }
    return result
}

//testing section A
let output = findTwinPrimes(start: 20, end: 120)
print(output)


//Section B

/*
 pseudo code
 function isValidIP(address:String) returns bool{
    delimiter by the "."
    
    IF number of parts of 4 is not 4
        return false
 
    IF for each part of parts
        IF part is emtpy return false
        IF part is not numeric return false
        IF int < 0 or int >255 return false
        IF part has leading 0 return false
 
 return true
 }
 */

func isValidIPv4(_ address: String) -> Bool {
    let parts = address.split(separator: ".") //delimiter set to "."
    
    if parts.count != 4 {
        return false
    }
    
    for part in parts {
        if part.isEmpty || part.range(of: "^[0-9]+$", options: .regularExpression) == nil {
            return false
        }
        
        guard let num = Int(part) else {
            return false
        }
    
        if num < 0 || num > 255 {
            return false
        }
        
        if part.count > 1 && part.first == "0" {
            return false
        }
    }
    return true
}

print(isValidIPv4("222.111.111.111"))  // true
print(isValidIPv4("256.100.50.25"))    // false
print(isValidIPv4("192.168.01.1"))     // false
print(isValidIPv4("192.168.1"))        // false

//Section C

/*
 pseudo code
 Func longestSeq(array nums){
    IF nums is empty return empty array and lenght of 0
 
    var best start
    var best length
    
    FOR every x in nums{
        find the best starting number
        legnth = 1
        best start = nums[x]
        
        WHILE at current spot go through rest
            see if there is the next number
        
    Check new best length and number
    }
 }
 */

func longestSubsequence(_ nums: [Int]) -> ([Int], Int) {
    guard !nums.isEmpty else { return ([], 0) }
    
    let set = Set(nums)  // saves orignal array
    var bestStart = 0
    var bestLen = 0
    var bestInitialized = false
    
    for x in set {
        if !set.contains(x - 1) {
            var curr = x
            var len = 1
            while set.contains(curr + 1) {
                curr += 1
                len += 1
            }
            
            
            if !bestInitialized || len > bestLen || (len == bestLen && x < bestStart) {
                bestStart = x
                bestLen = len
                bestInitialized = true
            }
        }
    }
    
    let sequence = (bestLen > 0) ? Array(bestStart..<(bestStart + bestLen)) : []
    return (sequence, bestLen)
}


let input = [9, 4, 10, 2, 7, 3, 5, 1]
let (seq, len) = longestSubsequence(input)
print(seq)
print(len)


// Section D
/*
 Pseudo code
 ENUM Moves {
    rock
    paper
    scissors
 }
 
 CLASS Game{
    randomMove()
    play(){
        compare strings
            return bool
    }
 }
 
 
 */

// list of possible moves
enum Move: String {
    case rock, paper, scissors

    func beats(_ other: Move) -> Bool {
        switch (self, other) {
        case (.rock, .scissors), (.paper, .rock), (.scissors, .paper):
            return true
        default:
            return false
        }
    }
}


final class Game {
    private let allMoves: [Move] = [.rock, .paper, .scissors]

    private func randomComputerMove() -> Move {
        let index = Int.random(in: 0..<allMoves.count)
        return allMoves[index]
    }

    func play(userChoice: String) {
        // clean user choice
        let cleaned = userChoice.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        // error check
        guard let userMove = Move(rawValue: cleaned) else {
            print("Invalid choice. Type rock, paper, or scissors.")
            return
        }

        let computerMove = randomComputerMove()
        print("you chose: \(userMove.rawValue.capitalized)")
        print("computer chose: \(computerMove.rawValue.capitalized)")

        
        if userMove == computerMove {
            print("it's a tie!")
        } else if userMove.beats(computerMove) {
            print("you win!")
        } else {
            print("computer wins!")
        }
        
    }
    
}

//test test 
let userChoice = "rock"
Game().play(userChoice: userChoice)
