<script setup lang="ts">
import { ref, onMounted } from 'vue'
import StartEleven from './components/StartEleven.vue'

interface Team {
  id: number
  name: string
  flag_url: string
  group_name: string
}

interface Player {
  id: number
  name: string
  position: string
  age: number
  club: string
  image_url: string | null
}

interface Match {
  id: number
  stage: string
  match_date: string
  home_score: number
  away_score: number
  home_penalties: number | null
  away_penalties: number | null
  home_team: string
  home_flag: string
  away_team: string
  away_flag: string
}

interface MatchEvent {
  id: number
  event_type: string
  minute: number
  player_name: string
  team_name: string
}

interface TopScorer {
  id: number
  ranking: number
  player_name: string
  goals: number
  team_name: string
  team_flag: string
}

const teams = ref<Team[]>([])
const players = ref<Player[]>([])
const matches = ref<Match[]>([])
const matchEvents = ref<Record<number, MatchEvent[]>>({})
const topScorers = ref<TopScorer[]>([])

const currentTab = ref<'teams' | 'matches' | 'scorers' | 'lineup' >('teams')
const selectedTeam = ref<Team | null>(null)
const selectedMatchId = ref<number | null>(null)

const errorMsg = ref('')
const successMsg = ref('')

const newPlayerName = ref('')
const newPlayerPosition = ref('')
const newPlayerAge = ref<number | null>(null)
const newPlayerClub = ref('')

// Hämtar alla lag från backend och sparar dem i sina lag
async function loadTeams() {
  try {
    const response = await fetch('http://localhost:3001/api/teams')

    if (!response.ok) {
      throw new Error('Could not load teams')
    }

    teams.value = await response.json()
  } catch (error) {
    console.error(error)
    errorMsg.value = 'Could not load teams'
  }
}
// Väljer ett lag och hämtar lagets spelare från backend
async function selectTeam(team: Team) {
  selectedTeam.value = team
  players.value = []
  errorMsg.value = ''
  successMsg.value = ''

  try {
    const response = await fetch(
      `http://localhost:3001/api/teams/${team.id}/players`
    )

    if (!response.ok) {
      throw new Error('Could not load players')
    }

    players.value = await response.json()
  } catch (error) {
    console.error(error)
    errorMsg.value = 'Could not load players'
  }
}
// lägger till en spelare i backend och uppdterar laget
async function addPlayer() {
  if (!selectedTeam.value) {
    errorMsg.value = 'Please select a team first'
    return
  }

  if (
    !newPlayerName.value ||
    !newPlayerPosition.value ||
    !newPlayerAge.value ||
    !newPlayerClub.value
  ) {
    errorMsg.value = 'Please fill in all fields'
    return
  }

  try {
    const response = await fetch('http://localhost:3001/api/players', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        name: newPlayerName.value,
        position: newPlayerPosition.value,
        age: newPlayerAge.value,
        club: newPlayerClub.value,
        image_url: null,
        team_id: selectedTeam.value.id
      })
    })

    if (!response.ok) {
      throw new Error('Could not add player')
    }

    const newPlayer: Player = await response.json()

    players.value.push(newPlayer)

    newPlayerName.value = ''
    newPlayerPosition.value = ''
    newPlayerAge.value = null
    newPlayerClub.value = ''

    errorMsg.value = ''
    successMsg.value = 'Player added successfully!'
  } catch (error) {
    console.error(error)
    errorMsg.value = 'Could not add player'
  }
}
// hämtar alla matcher från backend
async function loadMatches() {
  try {
    const response = await fetch('http://localhost:3001/api/matches')

    if (!response.ok) {
      throw new Error('Could not load matches')
    }

    matches.value = await response.json()
  } catch (error) {
    console.error(error)
    errorMsg.value = 'Could not load matches'
  }
}
// hämtar matchhändelser från backend
async function loadMatchEvents(matchId: number) {
  try {
    const response = await fetch(
      `http://localhost:3001/api/matches/${matchId}/events`
    )

    if (!response.ok) {
      throw new Error('Could not load match events')
    }

    matchEvents.value[matchId] = await response.json()
  } catch (error) {
    console.error(error)
  }
}
// öppnar eller stänger en match och hämtar matchhändelser
async function toggleMatch(matchId: number) {
  if (selectedMatchId.value === matchId) {
    selectedMatchId.value = null
    return
  }

  selectedMatchId.value = matchId
  await loadMatchEvents(matchId)
}
// hämtar toppskyttar från backend
async function loadTopScorers() {
  try {
    const response = await fetch(
      'http://localhost:3001/api/top-scorers'
    )

    if (!response.ok) {
      throw new Error('Could not load top goalscorers')
    }

    topScorers.value = await response.json()
  } catch (error) {
    console.error(error)
    errorMsg.value = 'Could not load top goalscorers'
  }
}
// hittar händelser som sker under matchens gång
function formatMinute(minute: number) {
  if (minute > 90 && minute <= 99) {
    return `90+${minute - 90}`
  }

  if (minute > 120) {
    return `120+${minute - 120}`
  }

  return minute.toString()
}

onMounted(() => {
  loadTeams()
  loadMatches()
  loadTopScorers()
})
</script>

<template>
  <div class="app-container">

    <header class="main-header">
      <h1>FIFA WORLD CUP 2026</h1>
    </header>

    <div v-if="errorMsg" class="message error-message">
      ⚠️ {{ errorMsg }}
    </div>

    <div v-if="successMsg" class="message success-message">
      ✅ {{ successMsg }}
    </div>

    <!-- navigeringsknappar -->
    <div class="tabs">
      <button
        class="tab-button"
        :class="{ active: currentTab === 'teams' }"
        @click="currentTab = 'teams'; selectedTeam = null"
      >
        🚩 Teams & Squads
      </button>

      <button
        class="tab-button"
        :class="{ active: currentTab === 'matches' }"
        @click="currentTab = 'matches'"
      >
        ⚽ Matches
      </button>

      <button
        class="tab-button"
        :class="{ active: currentTab === 'scorers' }"
        @click="currentTab = 'scorers'"
      >
        🏆 Top goalscorers
      </button>

      <button
        class="tab-button"
        :class="{ active: currentTab === 'lineup' }"
        @click="currentTab = 'lineup'"
      >
        👤 My Starting XI
      </button>
    </div>

    <!-- lagen och spelarna -->
    <section v-if="currentTab === 'teams'">
      <div v-if="!selectedTeam">
        <p class="intro-text">
          Click on a team to view the squad
        </p>

        <div class="team-grid">
          <article
            v-for="team in teams"
            :key="team.id"
            class="team-card"
            @click="selectTeam(team)"
          >
            <img
              :src="team.flag_url"
              :alt="team.name"
              class="team-flag"
            />

            <h3>{{ team.name }}</h3>

            <span class="group-badge">
              {{ team.group_name }}
            </span>
          </article>
        </div>
      </div>

      <!-- visar spelarna i laget -->
      <div v-else>
        <button
          class="back-button"
          @click="selectedTeam = null"
        >
          ⬅ Back to teams
        </button>

        <div class="selected-team-header">
          <img
            :src="selectedTeam.flag_url"
            :alt="selectedTeam.name"
            class="selected-team-flag"
          />

          <h2>{{ selectedTeam.name }} - Squad</h2>
        </div>

        <!-- lägger till spelare -->
        <div class="player-form">
          <h3>Add player</h3>

          <div class="form-fields">
            <input
              v-model="newPlayerName"
              type="text"
              placeholder="Name"
            />

            <input
              v-model="newPlayerPosition"
              type="text"
              placeholder="Position"
            />

            <input
              v-model.number="newPlayerAge"
              type="number"
              placeholder="Age"
            />

            <input
              v-model="newPlayerClub"
              type="text"
              placeholder="Club"
            />

            <button
              class="add-button"
              @click="addPlayer"
            >
              Add player
            </button>
          </div>
        </div>

        <!-- spelare -->
        <p v-if="players.length === 0">
          No players found.
        </p>

        <div class="player-grid">
          <article
            v-for="player in players"
            :key="player.id"
            class="player-card"
          >
            <div class="player-image-container">
              <img
                v-if="player.image_url"
                :src="player.image_url"
                :alt="player.name"
                class="player-image"
              />

              <span v-else class="player-placeholder">
                👤
              </span>
            </div>

            <h4>{{ player.name }}</h4>

            <strong class="player-position">
              {{ player.position }}
            </strong>

            <small>
              {{ player.club }} - age {{ player.age }}
            </small>
          </article>
        </div>
      </div>
    </section>

    <!-- alla matcher -->
    <section v-if="currentTab === 'matches'">
      <h2 class="section-title">
        Matches WC 2026
      </h2>

      <p v-if="matches.length === 0" class="empty-message">
        No matches found.
      </p>

      <div class="match-list">
        <article
          v-for="match in matches"
          :key="match.id"
          class="match-card"
          @click="toggleMatch(match.id)"
        >
          <div class="match-main">
            <div class="match-info">
              <strong>{{ match.stage }}</strong>
              <span>{{ match.match_date }}</span>
            </div>

            <div class="match-teams">
              <div class="match-team home-team">
                <span>{{ match.home_team }}</span>

                <img
                  :src="match.home_flag"
                  :alt="match.home_team"
                  class="match-flag"
                />
              </div>

              <div class="score">
                {{ match.home_score }} - {{ match.away_score }}
                <span
                  v-if="
                    match.home_penalties !== null &&
                    match.away_penalties !== null
                  "
                  class="penalty-score"
                >
                  Penalties: {{ match.home_penalties }} - {{ match.away_penalties }}
                </span>
              </div>

              <div class="match-team away-team">
                <img
                  :src="match.away_flag"
                  :alt="match.away_team"
                  class="match-flag"
                />

                <span>{{ match.away_team }}</span>
              </div>
            </div>
          </div>

          <!-- matchhändelserna -->
          <div
            v-if="selectedMatchId === match.id"
            class="match-events"
            @click.stop
          >
            <h4>Match events</h4>

            <p
              v-if="
                !matchEvents[match.id] ||
                matchEvents[match.id].length === 0
              "
              class="empty-message"
            >
              No match events found.
            </p>

            <div
              v-for="event in matchEvents[match.id] || []"
              :key="event.id"
              class="match-event"
            >
              <strong class="event-minute">
                {{ formatMinute(event.minute) }}'
              </strong>

              <span
                v-if="event.event_type === 'goal'"
                class="event-icon"
              >
                ⚽
              </span>

              <span
                v-else-if="event.event_type === 'yellow_card'"
                class="event-icon"
              >
                🟨
              </span>

              <span
                v-else-if="event.event_type === 'red_card'"
                class="event-icon"
              >
                🟥
              </span>

              <span class="event-player">
                {{ event.player_name }}
              </span>

              <span class="event-team">
                {{ event.team_name }}
              </span>
            </div>
          </div>
        </article>
      </div>
    </section>

    <!-- toppskyttarna -->
    <section v-if="currentTab === 'scorers'">
      <h2 class="section-title">
        🏆 Top goalscorers WC 2026
      </h2>

      <p v-if="topScorers.length === 0" class="empty-message">
        No goalscorers found.
      </p>

      <div class="scorer-list">
        <div
          v-for="scorer in topScorers"
          :key="scorer.id"
          class="scorer-card"
        >
          <strong class="scorer-ranking">
            {{ scorer.ranking }}.
          </strong>

          <img
            :src="scorer.team_flag"
            :alt="scorer.team_name"
            class="scorer-flag"
          />

          <div class="scorer-info">
            <strong>
              {{ scorer.player_name }}
            </strong>

            <small>
              {{ scorer.team_name }}
            </small>
          </div>


          <strong class="scorer-goals">
            {{ scorer.goals }} goals
          </strong>
        </div>
      </div>
    </section>


    <section v-if="currentTab === 'lineup'">
      <StartEleven />
    </section>

  </div>
</template>
