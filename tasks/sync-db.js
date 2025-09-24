
let times = 0

const syncDB = () => {
   times++
  console.log(`Tick cada 5 multiplo de 5: ${times}`);

  return times;
}

module.exports = {
  syncDB
};