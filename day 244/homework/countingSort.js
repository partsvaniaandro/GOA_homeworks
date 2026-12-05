const unsortedArr = [6, 1, 7, 1, 3, 5, 3, 6, 1, 5, 0, 3, 5, 1, 7, 2, 2, 7, 5, 3, 6, 0]

function findBiggest(arr){
    let biggest = arr[0]
    for(let i = 1; i< arr.length; i++){
        if(arr[i] > biggest){
            biggest = arr[i]
        }
    }
    return biggest
}

const biggestNum = findBiggest(unsortedArr)
const counts = new Array(biggestNum + 1).fill(0)



function countingSortNumbers(arr, counts){
    for(let i = 0; i < arr.length; i++){
        counts[arr[i]] += 1
    }
    for(let i = 0; i < counts.length - 1; i++){
        counts[i+1] += counts[i]
    }
    console.log(counts)
    const sorted = new Array(arr.length).fill(0)
    for(let i = 0; i < arr.length; i++){
        const placePosition = counts[arr[i]] - 1
        counts[arr[i]] -= 1
        sorted[placePosition] = arr[i]
    }
    return sorted
}

console.log(countingSortNumbers(unsortedArr, counts))