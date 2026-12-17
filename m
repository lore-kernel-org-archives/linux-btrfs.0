Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527340;
	b=o99yxl7VbdCfetZwMoEUwngtBkaDcG322u0oe1omR1tMkF3apwdRd3+8iOUnomt8zIxD
	 1FNtM8j/inQf3HfcMQ0MY1Me9LX1y+mssoQfecKTaLLhX8UO/vmh2K5qVIQtYKspuu8kP
	 3q2eEetVAjWQ7MWwJA3sfSFzxioMqCS8zpFk+H9BA+NVs7D3GibnV/QspiLvb2tPMd6Z0
	 l9iSSwbPk9oQ42pA9cDl4ZE3hpQzsD6pAwobzPIrnHCExkb/laPbmBCAfXCJloVLnd7wd
	 +0gkbMxpvEeKCntyoaFnp1mD3mDlEDo2sekJJRb4swwiM4eZPuZ3lMpXJgoxelOgk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3hH2J0P8ovJRVPvRiihDgKuWLEO0Dz8418Q8A7P3rnI=;
	b=VWZbpByjtPDnSClNfrTT3RMlI+kBUf/eftJz3H+9YtU4ZCxAc/b7i0xnqKEsoPwBkesk
	 TjUJMYR8bHOPkxdmNtNL4guCI8S4KCO2tbZZATsou0RYSXQc2h/mQZVIZ+AjWymILT6O+
	 unRE3R8d1OfLe5beHDaZnuS9QjsvTaXGmz0vGgWS2KkJLQmStVVR3ViWVomdn6bpB/LMs
	 1zDx9Ag8dk8nfwRJLfVEH7fTkBhlqtMyjAu5W/DOkI9bYizxICGYXu+VdNQ2klg08EjXj
	 TN96I1CAqaDbQp6mM2+tVNgYOx2GshigUt1uc1HJRCpHgylAiuEAU+eAb43ms0UeEiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbCsPByq;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE4C60A2607
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 17:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE4C60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbCsPByq
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so1180518eec.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 09:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527339; x=1798132139; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3hH2J0P8ovJRVPvRiihDgKuWLEO0Dz8418Q8A7P3rnI=;
        b=bbCsPByqHQpvpmdqDro7vKt9kA3mqRVMjsOlRlljIjTKEsYhsMJw3AwKHpn7k1JmM5
         MvEV4laSo9CA9bRWVYrnN0m89byikOixRYVDU29bziWhpQ9aAzvY1cOpPcXDEf+IY6FI
         NVt8LBoQyCLY+uIvHgNLiz0LD5K5sIvwPbyuxye7ITd54k0F/6yfTM49a4G4qeQGWv8s
         aDob+LqQ28Pwr40iha6/cnWRfcZC18pv2jTnh2Nx39IxwVo/9UjlMQ7o3ZA2NlOiIxYM
         CziNqmrk6PPTiyVqUaAizmhZwmeGyhPYDI6fBtR/6puKzQDPprN22+9awF+NrK3Msl94
         ws4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527339; x=1798132139;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hH2J0P8ovJRVPvRiihDgKuWLEO0Dz8418Q8A7P3rnI=;
        b=QNqd2b62Y9TXQlZkmpkxtAnoYZaz16SIDATMW0dL8ylSd/rvGZzVrodIUMAco2zfOR
         4/VUGNGdoUkKkI0kpd1yyyxAniPIdulyJCglmO3gyiG66Ht03AKKb5xo/QyPRtvum1S1
         OFvXpjb2STaUqCjsy2pK3PZvc9NxHiTPOlyLc3Zpua9jNkDpKEXgxCmsZ5lEPYS0tzVg
         v7vFVfhHT2XRJVs/3UV5GY9HaKVw07ud1gdIkDDmtkQMDGvY3iZQ+XNchcHq5z9KC5eg
         GNwy2M3+XteYCOKVmw4oRptNEtpWuuAnTQP6P17TSpel1y1USWPQsY51iGfcx46h6NBk
         0gbw==
X-Forwarded-Encrypted: i=1; AL+hErEJju7CN8W+1+6ALX3tWVyr2FPyxlT8g/7xn0tqddUXGbnZzxLAlgMQHKEvWWBJ9lEiM83eyW9stDhSsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjpn5cj2QzMSi5RLKoZusVHgV4KJrqzdhZVkz4I7T7jqPQUK/w
	rD27dxfqST78oyCgs1rR6L45+hKMNXxNVsXTQ9JVEt8Ia7D9RQiBhWKZyb8+G9+S4HyLOxo1mAk
	1OctVk20r6zcp8HwOJA==
X-Received: from dycqw14-n1.prod.google.com ([2002:a05:7300:c00e:10b0:38a:5131:792a])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:cd93:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a7222300amr2972201eec.4.1797527338311;
 Thu, 17 Dec 2026 09:08:58 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:43 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-5-penghuang@google.com>
Subject: [RFC PATCH v3 4/6] sched: Apply rwsem holder boost to the fair load weight
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

The previous patch publishes how urgent an rwsem's waiters are, but a
preempted holder still runs at its own weight and keeps them blocked.

Add p->rwsem_boost.prio (MAX_PRIO when none) and feed it into
set_load_weight().  p->prio, static_prio and rt_mutex PI are never
touched: a boost only raises the fair load weight (capped at nice -20)
and never leaves the fair class.

rwsem_boost_calc_prio() scans the held slots via
rwsem_top_waiter_prio() and boosts only when a waiter outranks the
holder.  On unlock, downgrade_write(), or a signal-interrupted read
wait, a boosted task recomputes without locks and takes rq->lock only
if its boost dropped, rescheduling if other fair tasks are runnable on
its CPU.  Leaving the fair class clears the boost; queued waiters also
sample their own boost so it propagates across rwsem chains.

The next patch adds the fair-class paths that apply the boost.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 include/linux/rwsem.h  |   1 +
 include/linux/sched.h  |   7 ++
 init/init_task.c       |   6 ++
 kernel/locking/rwsem.c | 103 ++++++++++++++++++++++++-----
 kernel/sched/core.c    | 113 ++++++++++++++++++++++++++++---
 kernel/sched/fair.c    | 146 +++++++++++++++++++++++++++++++++++++++++
 kernel/sched/sched.h   |  57 ++++++++++++++++
 7 files changed, 408 insertions(+), 25 deletions(-)

diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 9385a721ddcd..55c31f628097 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -375,6 +375,7 @@ DECLARE_STATIC_KEY_TRUE(rwsem_boost_used_key);
 void rwsem_boost_track_owned(struct rw_semaphore *sem);
 void rwsem_boost_untrack(struct rw_semaphore *sem);
 bool rwsem_boost_set(bool enable);
+void rwsem_boost_drop(void);
 #else
 static inline void rwsem_boost_track_owned(struct rw_semaphore *sem)
 {
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 5e48ff58e7d0..55e9f624ab8c 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -840,6 +840,8 @@ struct task_ipi_mask { };
 /**
  * struct rwsem_sched_boost - per-task rw_semaphore boost state
  * @nr_held:	number of non-NULL entries in @held
+ * @prio:	fair priority lent by waiters on @held, MAX_PRIO if none
+ * @boost_slot:	@held slot that set @prio, or RWSEM_SCHED_BOOST_SLOTS
  * @held:	rw_semaphores held, one slot per tracked acquisition
  *
  * Only the task itself writes @nr_held and @held, so the lock
@@ -847,9 +849,14 @@ struct task_ipi_mask { };
  * be granted (a blocking reader fills it before it queues) and cleared
  * before the rwsem is released or the wait is abandoned, so a
  * non-NULL slot always names an rwsem the task holds or waits for.
+ *
+ * @prio and @boost_slot are written under rq->lock; the task itself
+ * also reads them locklessly.
  */
 struct rwsem_sched_boost {
 	u8				nr_held;
+	u8				prio;
+	u8				boost_slot;
 	struct rw_semaphore		*held[RWSEM_SCHED_BOOST_SLOTS];
 } ____cacheline_aligned;
 #endif
diff --git a/init/init_task.c b/init/init_task.c
index ce7c2b07d855..f0cb5e2c4bec 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -134,6 +134,12 @@ struct task_struct init_task __aligned(L1_CACHE_BYTES) = {
 		.time_slice	= RR_TIMESLICE,
 	},
 	.tasks		= LIST_HEAD_INIT(init_task.tasks),
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	.rwsem_boost	= {
+		.prio		= MAX_PRIO,
+		.boost_slot	= RWSEM_SCHED_BOOST_SLOTS,
+	},
+#endif
 #ifdef CONFIG_SMP
 	.pushable_tasks	= PLIST_NODE_INIT(init_task.pushable_tasks, MAX_PRIO),
 #endif
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index 15275a0822ed..1e311f7aceb2 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -132,35 +132,79 @@ static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
  * another task can acquire or free @sem, scheduler inspection no
  * longer finds it.  Unlike tracking, ignore rwsem_boost_key and
  * irqs_disabled() so no slot outlives its lock; an acquire that was
- * not tracked can only end tracking early (losing boost).
+ * not tracked can only end tracking early (losing boost).  Unlock
+ * paths drop the boost themselves after the wakeup when a slot was
+ * cleared; rwsem_boost_untrack() does both for handoff callers.
  *
- * Return true if a tracked slot was cleared.
+ * Return the cleared slot index, or -1 if @sem was not tracked.
  */
-static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+static inline int __rwsem_boost_untrack(struct rw_semaphore *sem)
 {
 	struct rwsem_sched_boost *b;
 	u8 nr;
 	int i;
 
 	if (!static_branch_likely(&rwsem_boost_used_key))
-		return false;
+		return -1;
 
 	b = &current->rwsem_boost;
 	nr = b->nr_held;
 	if (nr == 0)
-		return false;
+		return -1;
 	/* IRQ/softirq unlocks pair with untracked trylocks. */
 	if (unlikely(!in_task()))
-		return false;
+		return -1;
 
 	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
 		if (b->held[i] == sem) {
 			WRITE_ONCE(b->held[i], NULL);
 			WRITE_ONCE(b->nr_held, nr - 1);
-			return true;
+			return i;
 		}
 	}
-	return false;
+	return -1;
+}
+
+static inline void rwsem_boost_maybe_drop_slot(int slot)
+{
+	struct rwsem_sched_boost *b;
+	u8 bslot;
+
+	if (slot < 0)
+		return;
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+	b = &current->rwsem_boost;
+	if (likely(READ_ONCE(b->prio) == MAX_PRIO))
+		return;
+	/*
+	 * Skip unrelated inner unlocks while the boosting slot still
+	 * holds its rwsem, avoiding a bounce on the outer sem->count.
+	 */
+	bslot = READ_ONCE(b->boost_slot);
+	if (bslot < RWSEM_SCHED_BOOST_SLOTS && bslot != slot &&
+	    b->held[bslot])
+		return;
+	if (likely(in_task()))
+		rwsem_boost_drop();
+}
+
+static inline void rwsem_boost_maybe_drop_sem(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b;
+	u8 bslot;
+
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return;
+	b = &current->rwsem_boost;
+	if (likely(READ_ONCE(b->prio) == MAX_PRIO))
+		return;
+	bslot = READ_ONCE(b->boost_slot);
+	if (bslot < RWSEM_SCHED_BOOST_SLOTS && b->held[bslot] != sem &&
+	    b->held[bslot])
+		return;
+	if (likely(in_task()))
+		rwsem_boost_drop();
 }
 
 /**
@@ -182,13 +226,16 @@ EXPORT_SYMBOL_GPL(rwsem_boost_track_owned);
  * @sem: rwsem that current holds
  *
  * Internal helper for rwsem_disown_read() and down_read_non_owner().
- * Task context only.
+ * Drops any boost that @sem gave current.  Task context only.
  */
 void rwsem_boost_untrack(struct rw_semaphore *sem)
 {
+	int slot;
+
 	preempt_disable();
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	preempt_enable();
+	rwsem_boost_maybe_drop_slot(slot);
 }
 EXPORT_SYMBOL_GPL(rwsem_boost_untrack);
 #else
@@ -200,9 +247,17 @@ static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
 {
 }
 
-static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+static inline int __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	return -1;
+}
+
+static inline void rwsem_boost_maybe_drop_slot(int slot)
+{
+}
+
+static inline void rwsem_boost_maybe_drop_sem(struct rw_semaphore *sem)
 {
-	return false;
 }
 #endif
 
@@ -565,7 +620,8 @@ struct rwsem_waiter *next_waiter(const struct rw_semaphore *sem,
 /*
  * Sample current's priority for boost decisions before taking
  * wait_lock, so recalc never chases w->task.  SCHED_IDLE ranks below
- * nice 19 unless PI-boosted into RT, and nice -20 caps it to protect
+ * nice 19 unless PI-boosted into RT, a transitive rwsem boost counts
+ * without changing current->prio, and nice -20 caps it to protect
  * RT/DL.
  */
 static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
@@ -579,6 +635,7 @@ static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
 	prio = READ_ONCE(current->prio);
 	if (READ_ONCE(current->policy) == SCHED_IDLE && prio >= MAX_RT_PRIO)
 		prio = MAX_PRIO;
+	prio = min_t(int, prio, READ_ONCE(current->rwsem_boost.prio));
 	waiter->boost_prio = max_t(int, prio, MAX_RT_PRIO);
 }
 
@@ -1402,12 +1459,16 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	long adjustment = -RWSEM_READER_BIAS;
 	long rcnt = (count >> RWSEM_READER_SHIFT);
 	struct rwsem_waiter waiter, *first;
+	int slot;
 	DEFINE_WAKE_Q(wake_q);
 
 	/*
+	 * Sample waiter priority before tracking @sem, so a tick cannot
+	 * boost current from @sem's own wait queue and poison it.
 	 * Track @sem before queueing, as rwsem_mark_wake() grants the
 	 * lock to queued readers before they run; out_nolock untracks.
 	 */
+	rwsem_waiter_init_prio(&waiter);
 	rwsem_boost_track(sem);
 
 	/*
@@ -1446,7 +1507,6 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	waiter.type = RWSEM_WAITING_FOR_READ;
 	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set = false;
-	rwsem_waiter_init_prio(&waiter);
 
 	raw_spin_lock_irq(&sem->wait_lock);
 	first = sem->first_waiter;
@@ -1517,9 +1577,11 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 
 out_nolock:
 	/* Under wait_lock: drop the slot before @sem may be freed. */
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	rwsem_del_wake_waiter(sem, &waiter, &wake_q);
 	__set_current_state(TASK_RUNNING);
+	/* Undo any boost that the signal wakeup took from the slot. */
+	rwsem_boost_maybe_drop_slot(slot);
 	lockevent_inc(rwsem_rlock_fail);
 	trace_contention_end(sem, -EINTR);
 	return ERR_PTR(-EINTR);
@@ -1782,13 +1844,14 @@ static inline int __down_write_trylock(struct rw_semaphore *sem)
  */
 static inline void __up_read(struct rw_semaphore *sem)
 {
+	int slot;
 	long tmp;
 
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
 	DEBUG_RWSEMS_WARN_ON(!is_rwsem_reader_owned(sem), sem);
 
 	preempt_disable();
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	rwsem_clear_reader_owned(sem);
 	tmp = atomic_long_add_return_release(-RWSEM_READER_BIAS, &sem->count);
 	DEBUG_RWSEMS_WARN_ON(tmp < 0, sem);
@@ -1800,6 +1863,9 @@ static inline void __up_read(struct rw_semaphore *sem)
 		rwsem_wake(sem);
 	}
 	preempt_enable();
+
+	/* Drop any boost after the wakeup, with preemption enabled. */
+	rwsem_boost_maybe_drop_slot(slot);
 }
 
 /*
@@ -1807,6 +1873,7 @@ static inline void __up_read(struct rw_semaphore *sem)
  */
 static inline void __up_write(struct rw_semaphore *sem)
 {
+	int slot;
 	long tmp;
 
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
@@ -1818,7 +1885,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 			    !rwsem_test_oflags(sem, RWSEM_NONSPINNABLE), sem);
 
 	preempt_disable();
-	__rwsem_boost_untrack(sem);
+	slot = __rwsem_boost_untrack(sem);
 	rwsem_clear_owner(sem);
 	tmp = atomic_long_fetch_add_release(-RWSEM_WRITER_LOCKED, &sem->count);
 	if (unlikely(tmp & RWSEM_FLAG_WAITERS)) {
@@ -1826,6 +1893,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 		rwsem_wake(sem);
 	}
 	preempt_enable();
+	rwsem_boost_maybe_drop_slot(slot);
 }
 
 /*
@@ -1852,6 +1920,7 @@ static inline void __downgrade_write(struct rw_semaphore *sem)
 		rwsem_downgrade_wake(sem);
 	}
 	preempt_enable();
+	rwsem_boost_maybe_drop_sem(sem);
 }
 
 #else /* !CONFIG_PREEMPT_RT */
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ea89471d4743..2e0e27641ed1 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -39,6 +39,7 @@
 #include <linux/sched/nohz.h>
 #include <linux/sched/rseq_api.h>
 #include <linux/sched/rt.h>
+#include <linux/rwsem.h>
 
 #include <linux/context_tracking.h>
 #include <linux/cpuset.h>
@@ -1562,18 +1563,113 @@ int tg_nop(struct task_group *tg, void *data)
 }
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static inline void rwsem_boost_fork(struct task_struct *p)
+{
+	BUILD_BUG_ON(MAX_PRIO > U8_MAX);
+
+	memset(&p->rwsem_boost, 0, sizeof(p->rwsem_boost));
+	p->rwsem_boost.prio = MAX_PRIO;
+	p->rwsem_boost.boost_slot = RWSEM_SCHED_BOOST_SLOTS;
+
+	/*
+	 * dup_task_struct() copied current->se.load without rq->lock;
+	 * it may be boosted or torn.  Recompute it so the child neither
+	 * inherits the boost nor seeds its PELT load_avg from it.
+	 */
+	set_load_weight(p, false);
+}
+
+/**
+ * rwsem_boost_calc_prio - Compute @p's rwsem boost priority
+ * @p: task whose held rwsems are inspected
+ * @best_slot: optional out-parameter for the slot supplying the boost
+ *
+ * Callers must ensure @p cannot run elsewhere (see struct
+ * rwsem_sched_boost).
+ *
+ * Return: the lowest fair priority of any waiter on @p's held rwsems
+ * if it outranks @p, or MAX_PRIO otherwise.
+ */
+int rwsem_boost_calc_prio(struct task_struct *p, u8 *best_slot)
+{
+	struct rwsem_sched_boost *b = &p->rwsem_boost;
+	int base_prio = rwsem_boost_base_prio(p);
+	u8 slot = RWSEM_SCHED_BOOST_SLOTS;
+	int best = MAX_PRIO;
+	int i;
+
+	if (best_slot)
+		*best_slot = RWSEM_SCHED_BOOST_SLOTS;
+
+	if (base_prio <= MAX_RT_PRIO)
+		return MAX_PRIO;
+
+	if (READ_ONCE(b->nr_held) == 0)
+		return MAX_PRIO;
+
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		struct rw_semaphore *sem = READ_ONCE(b->held[i]);
+		int wprio;
+
+		if (!sem)
+			continue;
+		wprio = rwsem_top_waiter_prio(sem);
+		if (wprio < best) {
+			best = wprio;
+			slot = i;
+			if (best <= MAX_RT_PRIO)
+				break;
+		}
+	}
+
+	/* Cap at nice -20; boost only if the waiter outranks @p. */
+	best = max_t(int, best, MAX_RT_PRIO);
+	if (best >= base_prio)
+		return MAX_PRIO;
+	if (best_slot)
+		*best_slot = slot;
+	return best;
+}
+
+/**
+ * rwsem_boost_drop - Drop current's rwsem boost after releasing a lock
+ *
+ * Only current writes its held[] and it still holds every rwsem listed
+ * there, so the boost can be recomputed without rq->lock.  Take the
+ * lock only if the boost dropped: releasing an rwsem that did not set
+ * it changes nothing, and upgrades are left to enqueue, preemption and
+ * the tick.
+ */
+void rwsem_boost_drop(void)
+{
+	struct task_struct *p = current;
+	struct rq_flags rf;
+	struct rq *rq;
+	u8 best_slot;
+	int new_prio;
+
+	new_prio = rwsem_boost_calc_prio(p, &best_slot);
+	if (new_prio <= READ_ONCE(p->rwsem_boost.prio) &&
+	    best_slot == READ_ONCE(p->rwsem_boost.boost_slot))
+		return;
+
+	rq = task_rq_lock(p, &rf);
+	if (p->sched_class == &fair_sched_class) {
+		update_rq_clock(rq);
+		rwsem_boost_drop_fair(rq, p);
+	}
+	task_rq_unlock(rq, p, &rf);
+}
+#else
+static inline void rwsem_boost_fork(struct task_struct *p) { }
+#endif
+
 void set_load_weight(struct task_struct *p, bool update_load)
 {
-	int prio = p->static_prio - MAX_RT_PRIO;
 	struct load_weight lw;
 
-	if (task_has_idle_policy(p)) {
-		lw.weight = scale_load(WEIGHT_IDLEPRIO);
-		lw.inv_weight = WMULT_IDLEPRIO;
-	} else {
-		lw.weight = scale_load(sched_prio_to_weight[prio]);
-		lw.inv_weight = sched_prio_to_wmult[prio];
-	}
+	calc_load_weight(p, &lw);
 
 	/*
 	 * SCHED_OTHER tasks have to update their load when changing their
@@ -4916,6 +5012,7 @@ int sched_fork(u64 clone_flags, struct task_struct *p)
 	 * Make sure we do not leak PI boosting priority to the child.
 	 */
 	p->prio = current->normal_prio;
+	rwsem_boost_fork(p);
 
 	uclamp_fork(p);
 
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 2d9d3d686261..1ef33739679f 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8199,6 +8199,151 @@ static inline void update_curr_eevdf(struct cfs_rq *cfs_rq)
 	update_curr(cfs_rq_of(cfs_rq->curr));
 }
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+/*
+ * Recompute fair task @p's load weight from its held rwsems without
+ * touching p->prio, so rt_mutex PI and syscall priorities stay
+ * orthogonal.  Callers hold @rq->lock with @p attached to cfs_rq->avg
+ * and not running elsewhere (see struct rwsem_sched_boost).
+ */
+static bool rwsem_boost_reweight_fair(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *se = &p->se;
+	struct cfs_rq *cfs_rq = cfs_rq_of(se);
+	struct load_weight lw;
+	u8 best_slot;
+	int new_boost;
+
+	lockdep_assert_rq_held(rq);
+
+	new_boost = rwsem_boost_calc_prio(p, &best_slot);
+	if (new_boost == p->rwsem_boost.prio) {
+		if (best_slot != p->rwsem_boost.boost_slot)
+			WRITE_ONCE(p->rwsem_boost.boost_slot, best_slot);
+		return false;
+	}
+
+	/* Sync @se and its cfs_rq PELT before reweight_entity(). */
+	update_load_avg(cfs_rq, se, UPDATE_TG);
+	WRITE_ONCE(p->rwsem_boost.prio, new_boost);
+	WRITE_ONCE(p->rwsem_boost.boost_slot, best_slot);
+	calc_load_weight(p, &lw);
+
+	if (se->on_rq)
+		update_curr_fair(rq);
+	reweight_entity(cfs_rq, se, lw.weight);
+	se->load.inv_weight = lw.inv_weight;
+
+	if (se->on_rq) {
+		struct sched_entity *gse = se;
+		struct cfs_rq *gcfs_rq;
+		unsigned long weight = NICE_0_LOAD;
+		bool has_parent = IS_ENABLED(CONFIG_FAIR_GROUP_SCHED) &&
+				  parent_entity(se);
+
+		for_each_sched_entity(gse, gcfs_rq) {
+			if (has_parent) {
+				update_load_avg(gcfs_rq, gse, UPDATE_TG);
+				update_cfs_group(gse);
+			}
+			weight = __calc_prop_weight(gcfs_rq, gse, weight);
+		}
+		reweight_eevdf(&rq->cfs, se, weight, true);
+	}
+	return true;
+}
+
+/*
+ * Clear @p's rwsem boost when it leaves fair_sched_class, so unlocking
+ * outside CFS never leaves a stale weight behind.  This runs before
+ * detach_task_cfs_rq(), so handle PELT like detach_entity_cfs_rq().
+ */
+static void rwsem_boost_clear_fair(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *se = &p->se;
+
+	lockdep_assert_rq_held(rq);
+
+	if (!rwsem_boost_active(p))
+		return;
+
+	/*
+	 * Wakeup still pending: no cfs_rq holds this load yet, but
+	 * rescale se->avg.load_avg to the restored weight so a later
+	 * attach_entity_load_avg() does not inflate load_sum.
+	 */
+	if (se->avg.last_update_time == 0) {
+		WRITE_ONCE(p->rwsem_boost.prio, MAX_PRIO);
+		WRITE_ONCE(p->rwsem_boost.boost_slot, RWSEM_SCHED_BOOST_SLOTS);
+		set_load_weight(p, false);
+		se->avg.load_avg = div_u64(se_weight(se) * se->avg.load_sum,
+					   get_pelt_divider(&se->avg));
+		return;
+	}
+	/* Sync @se and its cfs_rq PELT before reweight_entity(). */
+	update_load_avg(cfs_rq_of(se), se, 0);
+	WRITE_ONCE(p->rwsem_boost.prio, MAX_PRIO);
+	WRITE_ONCE(p->rwsem_boost.boost_slot, RWSEM_SCHED_BOOST_SLOTS);
+	set_load_weight(p, true);
+}
+
+/*
+ * Cancel @curr's slice protection and resched it.  Not lazy: a boost
+ * change, like a priority change in prio_changed_fair(), should not
+ * wait for the next tick.
+ */
+static void rwsem_boost_resched_fair(struct rq *rq, struct task_struct *curr)
+{
+	cancel_protect_slice(&curr->se);
+	resched_curr(rq);
+}
+
+/* True if running @p lost weight and another eligible fair task beats it. */
+static inline bool rwsem_boost_should_resched_fair(struct rq *rq,
+						   struct task_struct *p,
+						   int old_prio)
+{
+	struct sched_entity *best;
+
+	if (rwsem_boost_effective_prio(p) <= old_prio)
+		return false;
+	if (!task_current_donor(rq, p))
+		return false;
+	if (rq->cfs.h_nr_runnable <= 1)
+		return false;
+
+	/* Dequeue any eligible sched_delayed sleepers like wakeup_preempt. */
+	do {
+		best = pick_next_entity(rq, false);
+	} while (unlikely(!best) && rq->cfs.h_nr_runnable > 1);
+	return best && best != &p->se;
+}
+
+/*
+ * Refresh running @p's boost.  Return true if it lost the boost while
+ * other fair tasks wait, so the caller should reschedule.
+ */
+static bool rwsem_boost_refresh_curr_fair(struct rq *rq,
+					  struct task_struct *p)
+{
+	int old_prio = rwsem_boost_effective_prio(p);
+
+	if (!rwsem_boost_reweight_fair(rq, p))
+		return false;
+	return rwsem_boost_should_resched_fair(rq, p, old_prio);
+}
+
+/* Refresh @p's boost weight after rwsem unlock or downgrade_write(). */
+void rwsem_boost_drop_fair(struct rq *rq, struct task_struct *p)
+{
+	if (rwsem_boost_refresh_curr_fair(rq, p))
+		rwsem_boost_resched_fair(rq, p);
+}
+#else
+static inline void rwsem_boost_clear_fair(struct rq *rq,
+					  struct task_struct *p) { }
+#endif
+
 /*
  * The enqueue_task method is called before nr_running is
  * increased. Here we update the fair scheduling stats and
@@ -15538,6 +15683,7 @@ static void switching_from_fair(struct rq *rq, struct task_struct *p)
 
 static void switched_from_fair(struct rq *rq, struct task_struct *p)
 {
+	rwsem_boost_clear_fair(rq, p);
 	detach_task_cfs_rq(p);
 }
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 32f76551a0c5..dd6d5973cc44 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -4420,4 +4420,61 @@ void sched_push_current_non_preferred_cpu(struct rq *rq);
 static inline void sched_push_current_non_preferred_cpu(struct rq *rq) { }
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static inline bool rwsem_boost_active(const struct task_struct *p)
+{
+	return p->rwsem_boost.prio < MAX_PRIO;
+}
+
+/*
+ * Base CFS prio for boost decisions.  SCHED_IDLE tasks keep
+ * static_prio == NICE_TO_PRIO(0) but rank below nice 19.
+ */
+static inline int rwsem_boost_base_prio(const struct task_struct *p)
+{
+	return idle_policy(READ_ONCE(p->policy)) ?
+	       MAX_PRIO : READ_ONCE(p->static_prio);
+}
+
+/* True if @p is below nice -20 and can still be boosted. */
+static inline bool rwsem_boost_has_headroom(const struct task_struct *p)
+{
+	return rwsem_boost_base_prio(p) > MAX_RT_PRIO;
+}
+
+/* Effective fair prio; MAX_PRIO for an unboosted SCHED_IDLE task. */
+static inline int rwsem_boost_effective_prio(const struct task_struct *p)
+{
+	return min_t(int, rwsem_boost_base_prio(p), p->rwsem_boost.prio);
+}
+
+int rwsem_boost_calc_prio(struct task_struct *p, u8 *best_slot);
+void rwsem_boost_drop_fair(struct rq *rq, struct task_struct *p);
+#else
+static inline bool rwsem_boost_active(const struct task_struct *p)
+{
+	return false;
+}
+
+static inline int rwsem_boost_effective_prio(const struct task_struct *p)
+{
+	return p->static_prio;
+}
+#endif
+
+static inline void calc_load_weight(struct task_struct *p,
+				    struct load_weight *lw)
+{
+	int prio = rwsem_boost_effective_prio(p) - MAX_RT_PRIO;
+
+	/* Boosted SCHED_IDLE holders use normal nice weights. */
+	if (task_has_idle_policy(p) && !rwsem_boost_active(p)) {
+		lw->weight = scale_load(WEIGHT_IDLEPRIO);
+		lw->inv_weight = WMULT_IDLEPRIO;
+	} else {
+		lw->weight = scale_load(sched_prio_to_weight[prio]);
+		lw->inv_weight = sched_prio_to_wmult[prio];
+	}
+}
+
 #endif /* _KERNEL_SCHED_SCHED_H */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

