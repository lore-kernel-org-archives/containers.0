Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441256;
	b=bPrndD618/AvViI3ur0/nBQ+3bmOxK3dQWc8djRR/Lxwn3G2dZdSwx1gWI0h9RdF3Z9j
	 6DBcQAq15vT3VZhsKXSQlv1cFKyxpqI+G26RqakeKCQ7qKVOw+ozcgERAB1K/3CDPbPU+
	 FGXe4qZsgy0RQloYegNjSYSO/T6MBk4ZpvVnkNoUX/LBYpEQB3uX1fd+XP+PDUVSJDcZB
	 Tzpp0P0eHZwDd20Ogf3/s6tGkQLbX4GTdQTlJ1RV622OSos+PNeYQ3QEbowbPx9Q5Urq8
	 0jP0q95lZybbCnoIrIR41EjtN7AaUsrOO4biF5SEwPUO3OGj9RjzpS65tH8R5a9xbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KnK7HG9le8hkJkIdGJPfkJ2hFiKAPjecAf5smCNrM/A=;
	b=dMsu0xCrbM5hK4RUls1C2ccwgemzgvRzncusamflJ5wQ0sqDfU+uUVT5rbs1sA3BoM66
	 NRh2Jw27/KOEOqRVcyL5i9x3Tj6ybdvYFL187j5qKhIUC86ZLDxu33EbrU5Dp/Allk1VO
	 QiZSJXDkCK+3PYwwsio2vxfuMu35EVnk8BY45z3OpDdHjRe/wJXeeOXEkFVnkSLslMGwL
	 rtZiayIxUPehmVFc41P5M0qInzyZddicHHeIfM9s80zPts4KVxXjp4T26KGmR2pt7JnZ7
	 CQQIJutQvnR64kklu6qn2B9xrle8LVbYTzEdjMGmFEFK6TUfh6aveh25E50PfnU4D4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEvda4Gt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D7766606A6BF;
	Sat,  5 Dec 2026 03:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEvda4Gt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E480F1F00A11;
	Sat,  5 Dec 2026 03:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441256;
	bh=KnK7HG9le8hkJkIdGJPfkJ2hFiKAPjecAf5smCNrM/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZEvda4Gt8Pa5+Dn4cxOxly5GuIuFlvvaIXSw4PgjaQ+cJ7i3sowCwV9h4TTd7kZGh
	 GFBixNntLy5n9bQLcg1CWX0E0WEscADR7iKfR3kuqfjx6xvPfxYf16cBM6uUp4hSp/
	 uicCMPYyiAZaZvBLwY2BYLzt137Z/kDCRKcNlNcdRJt33cFWJ0PPDZRxjFX6v1ER78
	 tCMrw8H1MbIC6qxGEWSpjnEPVqPGGDRYEkbMrQrj4ryXZ+h1K1FiL/s2Px9F3/+xs0
	 I49IUsD/HFcBCIunJcOd/P3JGkcwle0xbvuZAop8ZYKuPK4xt/deD9GRUTtdWgnFrR
	 OiocvmsrFhk6g==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v10 12/28] runfd: Track init lifecycle via copy_process() and pid_namespace
Date: Sat,  5 Dec 2026 05:26:17 +0200
Message-ID: <20261205032633.1702772-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A run needs to record its init thread group's PID when bootstrapped
and capture its exit status and UID once all processes in the run
have terminated, without serializing normal fork() and exit() paths
inside the run.

Commit the bootstrap child reaper and bind pid_ns->run in
runfd_copy() after copy_process() attaches PIDs and drops
tasklist_lock, and invoke runfd_exit() from zap_pid_ns_processes()
after the run's PID namespace has killed and reaped all member
tasks.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/pid_namespace.h |  4 ++++
 include/linux/runfd.h         | 15 +++++++++++++
 kernel/fork.c                 |  4 ++++
 kernel/pid_namespace.c        |  2 ++
 kernel/runfd.c                | 41 +++++++++++++++++++++++++++++++++++
 5 files changed, 66 insertions(+)

diff --git a/include/linux/pid_namespace.h b/include/linux/pid_namespace.h
index b20baaa7e62b..996293e832db 100644
--- a/include/linux/pid_namespace.h
+++ b/include/linux/pid_namespace.h
@@ -15,6 +15,7 @@
 #define MAX_PID_NS_LEVEL 32
 
 struct fs_pin;
+struct run;
 
 #if defined(CONFIG_SYSCTL) && defined(CONFIG_MEMFD_CREATE)
 /* modes for vm.memfd_noexec sysctl */
@@ -45,6 +46,9 @@ struct pid_namespace {
 	struct user_namespace *user_ns;
 	struct ucounts *ucounts;
 	int reboot;	/* group exit code if this pidns was rebooted */
+#ifdef CONFIG_RUNFD
+	struct run *run;
+#endif
 	struct ns_common ns;
 	struct work_struct	work;
 } __randomize_layout;
diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index d7faba4da949..8f18afee7d5b 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -9,6 +9,7 @@
 
 #include <linux/refcount.h>
 #include <linux/spinlock.h>
+#include <linux/uidgid.h>
 #include <linux/wait.h>
 #include <uapi/linux/runfd.h>
 
@@ -17,6 +18,8 @@
 struct file;
 struct nsproxy;
 struct pid;
+struct pid_namespace;
+struct task_struct;
 struct user_namespace;
 
 /**
@@ -60,6 +63,7 @@ struct run {
 	struct user_namespace	*user_ns;
 	struct nsproxy		*ns;
 	struct pid		*init_pid;
+	kuid_t			init_uid;
 	spinlock_t		lock;		/* Guards run lifecycle state */
 	wait_queue_head_t	waitq;
 	unsigned int		flags;
@@ -69,6 +73,8 @@ struct run {
 #ifdef CONFIG_RUNFD
 void runfd_put(struct run *c);
 bool runfd_is_file(struct file *file);
+void runfd_copy(struct pid *pid, struct run *run);
+void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 #else
 static inline void runfd_put(struct run *c)
 {
@@ -78,6 +84,15 @@ static inline bool runfd_is_file(struct file *file)
 {
 	return false;
 }
+
+static inline void runfd_copy(struct pid *pid, struct run *run)
+{
+}
+
+static inline void runfd_exit(struct pid_namespace *pid_ns,
+			      struct task_struct *tsk)
+{
+}
 #endif /* CONFIG_RUNFD */
 
 #endif /* _LINUX_RUNFD_H */
diff --git a/kernel/fork.c b/kernel/fork.c
index 31c954cd00d7..46032e74e629 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -83,6 +83,7 @@
 #include <linux/fs_struct.h>
 #include <linux/magic.h>
 #include <linux/perf_event.h>
+#include <linux/runfd.h>
 #include <linux/posix-timers.h>
 #include <linux/user-return-notifier.h>
 #include <linux/oom.h>
@@ -2571,6 +2572,9 @@ __latent_entropy struct task_struct *copy_process(
 	syscall_tracepoint_update(p);
 	write_unlock_irq(&tasklist_lock);
 
+	if (likely(p->pid) && thread_group_leader(p))
+		runfd_copy(pid, NULL);
+
 	if (pidfile)
 		fd_install(pidfd, pidfile);
 
diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
index 127a5fd23e70..4ffef95f5e28 100644
--- a/kernel/pid_namespace.c
+++ b/kernel/pid_namespace.c
@@ -24,6 +24,7 @@
 #include <linux/sched/signal.h>
 #include <linux/idr.h>
 #include <linux/nstree.h>
+#include <linux/runfd.h>
 #include <uapi/linux/wait.h>
 #include "pid_sysctl.h"
 
@@ -280,6 +281,7 @@ void zap_pid_ns_processes(struct pid_namespace *pid_ns)
 		current->signal->group_exit_code = pid_ns->reboot;
 
 	acct_exit_ns(pid_ns);
+	runfd_exit(pid_ns, me);
 	return;
 }
 
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 019e90e8bf2f..2dfd5c55ca41 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -94,3 +94,44 @@ bool runfd_is_file(struct file *file)
 {
 	return file->f_op == &runfd_fops;
 }
+
+void runfd_copy(struct pid *pid, struct run *c)
+{
+	if (likely(!c || !is_child_reaper(pid)))
+		return;
+
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != RUNFD_FORKING)
+			return;
+		refcount_inc(&c->usage);
+		ns_of_pid(pid)->run = c;
+		WRITE_ONCE(c->init_pid, get_pid(pid));
+		WRITE_ONCE(c->state, RUNFD_RUNNING);
+	}
+}
+
+void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
+{
+	struct run *c = pid_ns->run;
+	struct task_struct *leader;
+	kuid_t uid;
+	int status;
+
+	if (!c)
+		return;
+
+	leader = tsk->group_leader;
+	uid = task_uid(leader);
+	status = (tsk->signal->flags & SIGNAL_GROUP_EXIT) ?
+		 tsk->signal->group_exit_code : leader->exit_code;
+
+	scoped_guard(spinlock, &c->lock) {
+		c->exit_code = status;
+		c->init_uid = uid;
+		WRITE_ONCE(c->state, RUNFD_DEAD);
+	}
+
+	pid_ns->run = NULL;
+	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
+	runfd_put(c);
+}
-- 
2.47.3

