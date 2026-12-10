<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'

interface Player {
  id: number
  name: string
  position: string
  age: number
  club: string
  image_url: string | null
  team_id: number
  team_name: string
}

interface LineupSlot {
  id: number
  label: string
  position: string
  player: Player | null
}

const allPlayers = ref<Player[]>([])
const selectedSlot = ref<LineupSlot | null>(null)
const errorMsg = ref('')

const lineup = ref<LineupSlot[]>([
  { id: 1, label: 'GK', position: 'Goalkeeper', player: null },

  { id: 2, label: 'LB', position: 'Defender', player: null },
  { id: 3, label: 'CB', position: 'Defender', player: null },
  { id: 4, label: 'CB', position: 'Defender', player: null },
  { id: 5, label: 'RB', position: 'Defender', player: null },

  { id: 6, label: 'CM', position: 'Midfielder', player: null },
  { id: 7, label: 'CM', position: 'Midfielder', player: null },
  { id: 8, label: 'CAM', position: 'Midfielder', player: null },

  { id: 9, label: 'LW', position: 'Striker', player: null },
  { id: 10, label: 'ST', position: 'Striker', player: null },
  { id: 11, label: 'RW', position: 'Striker', player: null }
])

// hämtar alla spelare från backend
async function loadPlayers() {
  try {
    const response = await fetch('http://localhost:3001/api/players')

    if (!response.ok) {
      throw new Error('Could not load players')
    }

    allPlayers.value = await response.json()
  } catch (error) {
    console.error(error)
    errorMsg.value = 'Could not load players'
  }
}

// filtrerar spelare baserat på position
const filteredPlayers = computed(() => {
  if (!selectedSlot.value) {
    return []
  }

  return allPlayers.value.filter(
    player => player.position === selectedSlot.value?.position
  )
})

//öppnar lista för att välja spelare för en position
function openPlayerList(slot: LineupSlot) {
  selectedSlot.value = slot
}

// väljer spelare för en position
function selectPlayer(player: Player) {
  if (!selectedSlot.value) {
    return
  }

  const alreadySelected = lineup.value.some(
    slot => slot.player?.id === player.id
  )

  if (alreadySelected) {
    errorMsg.value = 'This player is already in your starting XI'
    return
  }

  selectedSlot.value.player = player
  selectedSlot.value = null
  errorMsg.value = ''
}

// tar bort spelare
function removePlayer(slot: LineupSlot) {
  slot.player = null
}

// stänger listan med spelare
function closePlayerList() {
  selectedSlot.value = null
}
onMounted(() => {
  loadPlayers()
})
</script>

<template>
  <section class="starting-eleven-page">
    <h2>My Starting XI</h2>

    <p class="lineup-intro">
      Click on a position and choose a player.
    </p>

    <p v-if="errorMsg" class="lineup-error">
      {{ errorMsg }}
    </p>

    <div class="football-pitch">

      <div class="pitch-row forwards">
        <button
          v-for="slot in lineup.slice(8, 11)"
          :key="slot.id"
          class="position-card"
          @click="openPlayerList(slot)"
        >
          <span class="position-label">{{ slot.label }}</span>

          <strong v-if="slot.player">
            {{ slot.player.name }}
          </strong>

          <small v-if="slot.player">
            {{ slot.player.team_name }}
          </small>

          <span v-else>
            Choose player
          </span>
        </button>
      </div>

      <div class="pitch-row midfield">
        <button
          v-for="slot in lineup.slice(5, 8)"
          :key="slot.id"
          class="position-card"
          @click="openPlayerList(slot)"
        >
          <span class="position-label">{{ slot.label }}</span>

          <strong v-if="slot.player">
            {{ slot.player.name }}
          </strong>

          <small v-if="slot.player">
            {{ slot.player.team_name }}
          </small>

          <span v-else>
            Choose player
          </span>
        </button>
      </div>

      <div class="pitch-row defense">
        <button
          v-for="slot in lineup.slice(1, 5)"
          :key="slot.id"
          class="position-card"
          @click="openPlayerList(slot)"
        >
          <span class="position-label">{{ slot.label }}</span>

          <strong v-if="slot.player">
            {{ slot.player.name }}
          </strong>

          <small v-if="slot.player">
            {{ slot.player.team_name }}
          </small>

          <span v-else>
            Choose player
          </span>
        </button>
      </div>

      <div class="pitch-row goalkeeper">
        <button
          class="position-card"
          @click="openPlayerList(lineup[0])"
        >
          <span class="position-label">{{ lineup[0].label }}</span>

          <strong v-if="lineup[0].player">
            {{ lineup[0].player.name }}
          </strong>

          <small v-if="lineup[0].player">
            {{ lineup[0].player.team_name }}
          </small>

          <span v-else>
            Choose player
          </span>
        </button>
      </div>

    </div>

    <div v-if="selectedSlot" class="player-picker">
      <div class="player-picker-header">
        <h3>
          Choose {{ selectedSlot.label }}
        </h3>

        <button @click="closePlayerList">
          Close
        </button>
      </div>

      <div class="player-picker-list">
        <button
          v-for="player in filteredPlayers"
          :key="player.id"
          class="player-option"
          @click="selectPlayer(player)"
        >
          <div>
            <strong>{{ player.name }}</strong>
            <span>
              {{ player.team_name }} · {{ player.club }}
            </span>
          </div>
        </button>
      </div>
    </div>

    <div class="selected-lineup">
      <h3>Selected players</h3>

      <div
        v-for="slot in lineup"
        :key="slot.id"
        class="selected-player-row"
      >
        <strong>{{ slot.label }}</strong>

        <span v-if="slot.player">
          {{ slot.player.name }}
        </span>

        <span v-else>
          Empty
        </span>

        <button
          v-if="slot.player"
          @click="removePlayer(slot)"
        >
          Remove
        </button>
      </div>
    </div>
  </section>
</template>
