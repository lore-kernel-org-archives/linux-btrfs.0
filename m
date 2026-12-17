Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527334;
	b=ajoP0joGpTss/zU9zG192DBTu4IaCmhQLcS1XoKySZKD24qdXyybBbSdjZ+h/tceuNU8
	 /Gfo2HdQoSsod+dtQFzdUZXy+GvRbjQ6QYMgvnxsJ8z9z/lrjAZtSkcbRyLCVU4JlQBTL
	 9eozKgML4aQudVHFt1+bQSe5DTznPUx+SJ9laUFtTTT5vPyokXGo2O9x5VrTx1laRMATt
	 Rao1oVBkb8Y2JFd/d98WQ/qHZYy13wh2jKaOoxJkZgVVGc2vo46nHXKpPagdh70+2UQHr
	 qeQdu0J47981QeBsqE4xbT+C78ZF63cbpRBDhTLE+Uyj+bmymRhwNwbWWi6nRRu4atw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6OvCSbiagCMeKILE6cKiKXyJa0x6WRJzqx+zy0aRo+U=;
	b=BTTxo20qMR8vGzyXQXmcpQYbShzGpozzWPauURXC/kVEesrOT9UsgJxNZ0Y14aZxKgNv
	 RcSSVS2ZhYPT0DftzjfSWbQ1Gv3IogXi2fsAoeW5RhfI4COWZM5dOV+UJDx/yfRTA97hr
	 Bt2Gb90DKxxNjBqjdq8K3KjFu67Zsly09Ra7Q2S+gcQQ35dM5nQXAuzr0hpNNDZqBJBZL
	 3VYNNGIygqoBwZ9YtVPzZjcMTIqnC337T7STtxd5O7ZDOFekFBZbixDtWa5MxbfGJQTJf
	 anSvSVdIlT+vqrYGBnqQgM/g+f2kmXCZbh7Kr8vVzIrw/Y8UTiq49kfSqIsBsmMIV8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mIuOx7at;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555E5606A33D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 17:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555E5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mIuOx7at
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so1561958eec.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 09:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527333; x=1798132133; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OvCSbiagCMeKILE6cKiKXyJa0x6WRJzqx+zy0aRo+U=;
        b=mIuOx7atkF+tiUauU03VogXXZxs5rpIhJcRzmQSjCHoC2bE0H+O1SytJ8rQYY1hXis
         8S51aKXT7xLmZT7BdSc5Rw7hlBjZrTS2QvNz1vcfZBcSNQYAe++H5DfNYxW0p8nFFVex
         0mOCy9mBk1bKEUcMWdUysk2v7+In/4fTwMfGT1jNcu07yIPuNwGgt+Xy7sgoEkWtztmo
         m77pucIpUJnswXkop0HLpiJtbQRs6WbsZOrJLHARngyHBvRgM6oIANzxZo5ZuvF/vWUM
         s3XASGbAJod269US4LRuDmiHvJUB9yv95jrzWKsG4ghfcuUPwqEfeE+J1hVfTNc5fN7j
         g9IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527333; x=1798132133;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OvCSbiagCMeKILE6cKiKXyJa0x6WRJzqx+zy0aRo+U=;
        b=2qwDEg1g/MVFITcd3s3jTGLNbix5oQEtg4RLJDgrqYy6EjuPwwd0Ww5ABBZZEcSnLs
         ocY6zgrJoVxmXH2cvSv6vtwz38qu1R3QC5LWiTGAv2QJcfL99y+Fu1cmoEEneb9fD44v
         0LpZ+/RIf/dOw2782JhR8rgQhZaxD9wmkmgb2/s8vuP/GzWdCVsebn30YZpqordT3mN/
         0Yi/RP6Hyddfoo4boYRjl7NefEL+OMJqnwLUN6lcHVPUJCd1xP29ApdsenG43EWCCUh8
         7VyiSKutBaSR+isPuEBmpzMAiHzKXiuYy93bMsnDkbvsPVQl0waaKw/jMFYK3zt9JnVO
         0qlQ==
X-Forwarded-Encrypted: i=1; AL+hErFpsntLFOn6Y1PEnTzE9+NBGBTm/CP/L+Cjbi4saq/QUrgcAtHyxqzOwyyzOjdXB53veTbZDU0o0/XWcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoD4VzCFritF3F2M3z63TPPj9jvchv/DAb/0okqzOJV6Ch8ijL
	PCVAUKsTRVlJcFAWYvLv/869nnbUng2OPHqDRjMl3X1MoY1M+8a42kpyXGJzvNBiErXWPMYl8af
	Tn4J9gMtcENhY4H/p3Q==
X-Received: from dybts15.prod.google.com ([2002:a05:7300:f58f:b0:386:b9bf:ecab])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6d06:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a72595bc4mr3418843eec.9.1797527332890;
 Thu, 17 Dec 2026 09:08:52 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:40 -0800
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
Message-ID: <20261217170850.3003141-2-penghuang@google.com>
Subject: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

An rw_semaphore does not track its readers: sem->owner keeps at most
the last reader as a hint, because tracking all readers in the lock
was considered too expensive.  Nothing can find the tasks holding an
rwsem for read.

Track the other way round: record up to RWSEM_SCHED_BOOST_SLOTS (4)
held rwsems per task in a cacheline-aligned struct rwsem_sched_boost
so later patches can boost preempted holders.

Only current writes held[] and nr_held, adding no atomics to the
fastpath.  Trylocks check the static branch first and skip IRQ or
irqs_disabled() callers (e.g. BPF helpers that defer unlock to
irq_work).  A blocking reader takes a slot before queueing, because
rwsem_mark_wake() grants the lock before the reader runs; an
interrupted wait drops it under wait_lock.  Slots are cleared before
sem->count is released, so they never outlive their lock.

down_read_non_owner() drops its slot immediately.  Add
rwsem_disown_read() and rwsem_own_read() for callers that hand off a
held read lock across tasks (wrapping both lockdep and per-task
tracking).  A v7.4-rc5 audit found one plain rwsem released
cross-task (btrfs io_uring encoded reads, converted next); all
*_non_owner() releases already pair with untracked acquisitions.

Add CONFIG_RWSEM_SCHED_BOOST (default n) and rwsem_sched_boost=.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 .../admin-guide/kernel-parameters.txt         |   5 +
 include/linux/rwsem.h                         |  52 ++++
 include/linux/sched.h                         |  25 ++
 kernel/Kconfig.locks                          |  15 ++
 kernel/locking/rwsem.c                        | 232 ++++++++++++++++--
 5 files changed, 313 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..2c5207dd9c53 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6778,6 +6778,11 @@ Kernel parameters
 
 	rw		[KNL] Mount root device read-write on boot
 
+	rwsem_sched_boost=
+			[KNL] Enable or disable rwsem scheduler priority
+			boosting when CONFIG_RWSEM_SCHED_BOOST=y.
+			Defaults to 1 (enabled). Format: <bool>
+
 	S		[KNL] Run init in single mode
 
 	s390_iommu=	[HW,S390]
diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 6a1a7bae5f81..4bd533bc74f4 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -327,8 +327,60 @@ extern void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
 # define down_write_nest_lock(sem, nest_lock)	down_write(sem)
 # define down_write_nested(sem, subclass)	down_write(sem)
 # define down_write_killable_nested(sem, subclass)	down_write_killable(sem)
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+void down_read_non_owner(struct rw_semaphore *sem) __acquires_shared(sem);
+void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
+#else
 # define down_read_non_owner(sem)		down_read(sem)
 # define up_read_non_owner(sem)			up_read(sem)
 #endif
+#endif
+
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#include <linux/jump_label.h>
+
+DECLARE_STATIC_KEY_TRUE(rwsem_boost_used_key);
+
+void rwsem_boost_track_owned(struct rw_semaphore *sem);
+void rwsem_boost_untrack(struct rw_semaphore *sem);
+bool rwsem_boost_set(bool enable);
+#else
+static inline void rwsem_boost_track_owned(struct rw_semaphore *sem)
+{
+}
+
+static inline void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+}
+#endif
+
+/**
+ * rwsem_disown_read - Hand off read ownership of @sem to another task
+ * @sem: rw_semaphore currently held for read by current
+ *
+ * Call before queuing asynchronous work whose completion may release
+ * @sem from another task.  Clears lockdep and per-task boost tracking
+ * in the submitting task.
+ */
+static inline void rwsem_disown_read(struct rw_semaphore *sem)
+	__no_context_analysis __releases_shared(sem)
+{
+	rwsem_boost_untrack(sem);
+	rwsem_release(&sem->dep_map, _THIS_IP_);
+}
+
+/**
+ * rwsem_own_read - Claim read ownership of a disowned @sem
+ * @sem: rw_semaphore previously disowned with rwsem_disown_read()
+ *
+ * Call at the start of the task context that will release @sem, or on
+ * synchronous submission failure to reclaim ownership in the caller.
+ */
+static inline void rwsem_own_read(struct rw_semaphore *sem)
+	__no_context_analysis __acquires_shared(sem)
+{
+	rwsem_acquire_read(&sem->dep_map, 0, 1, _THIS_IP_);
+	rwsem_boost_track_owned(sem);
+}
 
 #endif /* _LINUX_RWSEM_H */
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 7cd8df8f463c..5e48ff58e7d0 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -78,6 +78,7 @@ struct rcu_node;
 struct reclaim_state;
 struct root_domain;
 struct rq;
+struct rw_semaphore;
 struct sched_attr;
 struct sched_dl_entity;
 struct seq_file;
@@ -833,6 +834,26 @@ struct task_ipi_mask {
 struct task_ipi_mask { };
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#define RWSEM_SCHED_BOOST_SLOTS		4
+
+/**
+ * struct rwsem_sched_boost - per-task rw_semaphore boost state
+ * @nr_held:	number of non-NULL entries in @held
+ * @held:	rw_semaphores held, one slot per tracked acquisition
+ *
+ * Only the task itself writes @nr_held and @held, so the lock
+ * fastpaths need no atomics.  A slot is filled before the rwsem can
+ * be granted (a blocking reader fills it before it queues) and cleared
+ * before the rwsem is released or the wait is abandoned, so a
+ * non-NULL slot always names an rwsem the task holds or waits for.
+ */
+struct rwsem_sched_boost {
+	u8				nr_held;
+	struct rw_semaphore		*held[RWSEM_SCHED_BOOST_SLOTS];
+} ____cacheline_aligned;
+#endif
+
 struct task_struct {
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 	/*
@@ -927,6 +948,10 @@ struct task_struct {
 	struct uclamp_se		uclamp[UCLAMP_CNT];
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	struct rwsem_sched_boost	rwsem_boost;
+#endif
+
 	struct sched_statistics         stats;
 
 #ifdef CONFIG_PREEMPT_NOTIFIERS
diff --git a/kernel/Kconfig.locks b/kernel/Kconfig.locks
index 1c6423aafcd4..43202190dd97 100644
--- a/kernel/Kconfig.locks
+++ b/kernel/Kconfig.locks
@@ -279,3 +279,18 @@ config ARCH_HAS_MMIOWB
 config MMIOWB
 	def_bool y if ARCH_HAS_MMIOWB
 	depends on SMP
+
+config RWSEM_SCHED_BOOST
+	bool "Scheduler priority boost for contended rw_semaphores"
+	depends on !PREEMPT_RT
+	help
+	  Track held rw_semaphores per task and temporarily raise the load
+	  weight of fair holders that block higher-priority waiters, to
+	  mitigate reader and writer priority inversion.
+
+	  Every rwsem lock and unlock records or clears a per-task slot
+	  (no atomic operations), and task_struct grows by one cache line
+	  (64 bytes on x86_64/arm64).  Boot with rwsem_sched_boost=0 to
+	  turn the tracking off.
+
+	  If unsure, say N.
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..dbad91bb6f47 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -28,8 +28,184 @@
 #include <linux/rwsem.h>
 #include <linux/atomic.h>
 #include <linux/hung_task.h>
+#include <linux/jump_label.h>
+#include <linux/mutex.h>
 #include <trace/events/lock.h>
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static DEFINE_STATIC_KEY_TRUE(rwsem_boost_key);
+/*
+ * Sticky key: stays disabled if booted with rwsem_sched_boost=0 until
+ * rwsem_boost_set(true) enables it, so unlock and scheduler fastpaths
+ * avoid loading task_struct.rwsem_boost when disabled at boot, while a
+ * runtime rwsem_boost_set(false) still drains existing slots.
+ */
+DEFINE_STATIC_KEY_TRUE(rwsem_boost_used_key);
+static DEFINE_MUTEX(rwsem_boost_lock);
+
+static bool __rwsem_boost_set(bool enable)
+{
+	bool was_enabled = static_key_enabled(&rwsem_boost_key);
+
+	if (enable) {
+		static_branch_enable(&rwsem_boost_used_key);
+		static_branch_enable(&rwsem_boost_key);
+	} else {
+		static_branch_disable(&rwsem_boost_key);
+	}
+	return was_enabled;
+}
+
+/**
+ * rwsem_boost_set - Enable or disable rwsem holder boosting
+ * @enable: track held rwsems and publish waiter priorities if true
+ *
+ * Sleepable context only; serialized internally.
+ *
+ * Return: the previous state.
+ */
+bool rwsem_boost_set(bool enable)
+{
+	guard(mutex)(&rwsem_boost_lock);
+	return __rwsem_boost_set(enable);
+}
+
+static int __init rwsem_boost_cmdline(char *str)
+{
+	bool enable;
+
+	if (kstrtobool(str, &enable) != 0)
+		return 0;
+	__rwsem_boost_set(enable);
+	if (!enable && current->rwsem_boost.nr_held == 0)
+		static_branch_disable(&rwsem_boost_used_key);
+	return 1;
+}
+__setup("rwsem_sched_boost=", rwsem_boost_cmdline);
+
+static inline void __rwsem_boost_track(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b = &current->rwsem_boost;
+	int i;
+
+	/* rwsems do not recurse; a recursive trylock takes a slot. */
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		if (!b->held[i]) {
+			WRITE_ONCE(b->held[i], sem);
+			WRITE_ONCE(b->nr_held, b->nr_held + 1);
+			return;
+		}
+	}
+}
+
+/*
+ * Record @sem in a free held[] slot so the scheduler can find the
+ * holders of a contended rwsem.  Blocking acquisitions call this
+ * directly: might_sleep() guarantees task context.
+ */
+static inline void rwsem_boost_track(struct rw_semaphore *sem)
+{
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
+	__rwsem_boost_track(sem);
+}
+
+/*
+ * Trylocks can run in IRQ context or with IRQs disabled, e.g. BPF
+ * helpers that defer the unlock to irq_work and release the lock
+ * with up_read_non_owner().  Leave those untracked.  Check the static
+ * branch first so rwsem_sched_boost=0 avoids reading IRQ flags.
+ */
+static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
+{
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
+	if (unlikely(!in_task()))
+		return;
+	if (unlikely(irqs_disabled()))
+		return;
+	__rwsem_boost_track(sem);
+}
+
+/*
+ * Clear @sem from held[] before sem->count is released, so that once
+ * another task can acquire or free @sem, scheduler inspection no
+ * longer finds it.  Unlike tracking, ignore rwsem_boost_key and
+ * irqs_disabled() so no slot outlives its lock; an acquire that was
+ * not tracked can only end tracking early (losing boost).
+ *
+ * Return true if a tracked slot was cleared.
+ */
+static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b;
+	u8 nr;
+	int i;
+
+	if (!static_branch_likely(&rwsem_boost_used_key))
+		return false;
+
+	b = &current->rwsem_boost;
+	nr = b->nr_held;
+	if (nr == 0)
+		return false;
+	/* IRQ/softirq unlocks pair with untracked trylocks. */
+	if (unlikely(!in_task()))
+		return false;
+
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		if (b->held[i] == sem) {
+			WRITE_ONCE(b->held[i], NULL);
+			WRITE_ONCE(b->nr_held, nr - 1);
+			return true;
+		}
+	}
+	return false;
+}
+
+/**
+ * rwsem_boost_track_owned - Track an already-held @sem in current
+ * @sem: rwsem whose ownership current is claiming
+ *
+ * Internal helper for rwsem_own_read().  Task context only.
+ */
+void rwsem_boost_track_owned(struct rw_semaphore *sem)
+{
+	preempt_disable();
+	rwsem_boost_track(sem);
+	preempt_enable();
+}
+EXPORT_SYMBOL_GPL(rwsem_boost_track_owned);
+
+/**
+ * rwsem_boost_untrack - Stop tracking @sem as held by current
+ * @sem: rwsem that current holds
+ *
+ * Internal helper for rwsem_disown_read() and down_read_non_owner().
+ * Task context only.
+ */
+void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	preempt_disable();
+	__rwsem_boost_untrack(sem);
+	preempt_enable();
+}
+EXPORT_SYMBOL_GPL(rwsem_boost_untrack);
+#else
+static inline void rwsem_boost_track(struct rw_semaphore *sem)
+{
+}
+
+static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
+{
+}
+
+static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	return false;
+}
+#endif
+
 #ifndef CONFIG_PREEMPT_RT
 #include "lock_events.h"
 
@@ -255,6 +431,7 @@ static inline bool rwsem_read_trylock(struct rw_semaphore *sem, long *cntp)
 
 	if (!(*cntp & RWSEM_READ_FAILED_MASK)) {
 		rwsem_set_reader_owned(sem);
+		rwsem_boost_track(sem);
 		return true;
 	}
 
@@ -1021,6 +1198,12 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	struct rwsem_waiter waiter, *first;
 	DEFINE_WAKE_Q(wake_q);
 
+	/*
+	 * Track @sem before queueing, as rwsem_mark_wake() grants the
+	 * lock to queued readers before they run; out_nolock untracks.
+	 */
+	rwsem_boost_track(sem);
+
 	/*
 	 * To prevent a constant stream of readers from starving a sleeping
 	 * writer, don't attempt optimistic lock stealing if the lock is
@@ -1125,6 +1308,8 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	return sem;
 
 out_nolock:
+	/* Under wait_lock: drop the slot before @sem may be freed. */
+	__rwsem_boost_untrack(sem);
 	rwsem_del_wake_waiter(sem, &waiter, &wake_q);
 	__set_current_state(TASK_RUNNING);
 	lockevent_inc(rwsem_rlock_fail);
@@ -1327,6 +1512,7 @@ static inline int __down_read_trylock(struct rw_semaphore *sem)
 		if (atomic_long_try_cmpxchg_acquire(&sem->count, &tmp,
 						    tmp + RWSEM_READER_BIAS)) {
 			rwsem_set_reader_owned(sem);
+			rwsem_boost_track_trylock(sem);
 			ret = 1;
 			break;
 		}
@@ -1344,9 +1530,14 @@ static __always_inline int __down_write_common(struct rw_semaphore *sem, int sta
 
 	preempt_disable();
 	if (unlikely(!rwsem_write_trylock(sem))) {
-		if (IS_ERR(rwsem_down_write_slowpath(sem, state)))
+		sem = rwsem_down_write_slowpath(sem, state);
+		if (IS_ERR(sem)) {
 			ret = -EINTR;
+			goto out;
+		}
 	}
+	rwsem_boost_track(sem);
+out:
 	preempt_enable();
 	return ret;
 }
@@ -1368,6 +1559,8 @@ static inline int __down_write_trylock(struct rw_semaphore *sem)
 	preempt_disable();
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
 	ret = rwsem_write_trylock(sem);
+	if (ret == 1)
+		rwsem_boost_track_trylock(sem);
 	preempt_enable();
 
 	return ret;
@@ -1384,6 +1577,7 @@ static inline void __up_read(struct rw_semaphore *sem)
 	DEBUG_RWSEMS_WARN_ON(!is_rwsem_reader_owned(sem), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_reader_owned(sem);
 	tmp = atomic_long_add_return_release(-RWSEM_READER_BIAS, &sem->count);
 	DEBUG_RWSEMS_WARN_ON(tmp < 0, sem);
@@ -1413,6 +1607,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 			    !rwsem_test_oflags(sem, RWSEM_NONSPINNABLE), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_owner(sem);
 	tmp = atomic_long_fetch_add_release(-RWSEM_WRITER_LOCKED, &sem->count);
 	if (unlikely(tmp & RWSEM_FLAG_WAITERS)) {
@@ -1735,21 +1930,6 @@ void _down_write_nest_lock(struct rw_semaphore *sem, struct lockdep_map *nest)
 }
 EXPORT_SYMBOL(_down_write_nest_lock);
 
-void down_read_non_owner(struct rw_semaphore *sem)
-	__no_context_analysis
-{
-	might_sleep();
-	__down_read(sem);
-	/*
-	 * The owner value for a reader-owned lock is mostly for debugging
-	 * purpose only and is not critical to the correct functioning of
-	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
-	 * context here.
-	 */
-	__rwsem_set_reader_owned(sem, NULL);
-}
-EXPORT_SYMBOL(down_read_non_owner);
-
 void down_write_nested(struct rw_semaphore *sem, int subclass)
 	__no_context_analysis
 {
@@ -1775,6 +1955,26 @@ int __sched down_write_killable_nested(struct rw_semaphore *sem, int subclass)
 }
 EXPORT_SYMBOL(down_write_killable_nested);
 
+#endif
+
+#if defined(CONFIG_DEBUG_LOCK_ALLOC) || defined(CONFIG_RWSEM_SCHED_BOOST)
+void down_read_non_owner(struct rw_semaphore *sem)
+	__no_context_analysis
+{
+	might_sleep();
+	__down_read(sem);
+	/* Another context releases it: leave no slot behind. */
+	rwsem_boost_untrack(sem);
+	/*
+	 * The owner value for a reader-owned lock is mostly for debugging
+	 * purpose only and is not critical to the correct functioning of
+	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
+	 * context here.
+	 */
+	__rwsem_set_reader_owned(sem, NULL);
+}
+EXPORT_SYMBOL(down_read_non_owner);
+
 void up_read_non_owner(struct rw_semaphore *sem)
 	__no_context_analysis
 {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

