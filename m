Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094681;
	b=PcZp4wV4+SmyEN0QtQf8GVCcTU4rzvOn4nxx/7feMAZQUB52yu83lSZBUj5FRZsLw6yB
	 MM0dFvFJVhmlsnrwDhdB1ZnHop4TQ5/nuFMJnWYOdL0vR40xPdKLfa0EY5fJnxCUPbV8K
	 fBxhdMXWny1BW2Ez0ytZCx1aj8Rb7OT/+zSC5ByRH5U1V8J5fWZWfaokAw4m/doOTiwqu
	 1Jz4N/3j0rgDOruxnQ5Or1vJFs9MsavuBiOi3ABtXlyKDeBxCc50DedzJEAK2zqH3omlp
	 f4G91XruifUwoBdEJ53eULfDwH5Jkiz96LRZ+MRNU2Dplk1qvOu3EjsCju74oI70VPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E5knFnxX67hxcB6CawMXQ36Qz5FyF29gTVT6sfNb1Vg=;
	b=bYLcKg+1aC5ZJScgTvlEAd7EaXK4/uY3OSqoV4+3QkOb1Oc2Mqfrx0aISnl6IqfbMQwS
	 hjnuX6v6O2bmvBpLKRvLQ+Rb8zP8FCch2i3r1Qhs7sNlYASSsiuk2AtH6jU/zlFfC8FA8
	 xjfqucCJLVam7NokKUEjwGuLTO5aZS7848UWg5LfKBjVfP2J1UJJwRJoYqHe4OjVnpet8
	 Ow26OaaaGF6NE2MyKspTSGOwuiBSZa0KuiZfligURbGASeRSdCExr2SeIDnDosLkWYPFl
	 GFrY9l1jvWgN0CDPgqqieiNPa+zWTYgm19/AwJcjYyLkMUwX3b876wvzqylZ9ngr0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyHWNUzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AA8D4606A68D;
	Tue,  1 Dec 2026 03:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyHWNUzM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 709BD1F0093A;
	Tue,  1 Dec 2026 03:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094681;
	bh=E5knFnxX67hxcB6CawMXQ36Qz5FyF29gTVT6sfNb1Vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lyHWNUzMhlGVE4/d8zQf0cRkuio8tiYEq9hI16iVAGN3N+qkuiraItsNmrQTkktKl
	 OuFXF1AM2xcSvFVA/WuNGgwuB815y0vonG3VFMmUl1FWicmY9V1N+fS2tp6bUF7H+Q
	 akdXJohB0FN9eEN4i9zhD6yAgwE8X6DjArQ8KyW2bfheIV3psYuWLDXmhaz3EHlYZZ
	 7RRAbtvxrC9Ab9ieV08RLEvqMGa6Y91f1FrTKrKAD7ks0PskJTe5Q1U3ghldadrT88
	 WLl+GihXfhnm4adujPVq5QEkAY2cI1vDGX7Q09hfnR63zihrEIiEIIY/1IpQSbMo0i
	 bY0GjBHpXJEFg==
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
Subject: [RFC PATCH v9 13/29] nsexec: Track init lifecycle via copy_process() and pid_namespace
Date: Tue,  1 Dec 2026 05:09:45 +0200
Message-ID: <20261201031002.593830-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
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

An nsexec needs to record its init thread group's PID when bootstrapped
and capture its exit status and UID once all processes in the nsexec
have terminated, without serializing normal fork() and exit() paths
inside the nsexec.

Commit the bootstrap child reaper and bind pid_ns->nsexec in
nsexec_copy() after copy_process() attaches PIDs and drops
tasklist_lock, and invoke nsexec_exit() from zap_pid_ns_processes()
after the nsexec's PID namespace has killed and reaped all member
tasks.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsexec.h        | 15 +++++++++++++
 include/linux/pid_namespace.h |  4 ++++
 kernel/fork.c                 |  4 ++++
 kernel/nsexec.c               | 41 +++++++++++++++++++++++++++++++++++
 kernel/pid_namespace.c        |  2 ++
 5 files changed, 66 insertions(+)

diff --git a/include/linux/nsexec.h b/include/linux/nsexec.h
index 9ebab74cbed4..443561072578 100644
--- a/include/linux/nsexec.h
+++ b/include/linux/nsexec.h
@@ -9,6 +9,7 @@
 
 #include <linux/refcount.h>
 #include <linux/spinlock.h>
+#include <linux/uidgid.h>
 #include <linux/wait.h>
 #include <uapi/linux/nsexec.h>
 
@@ -17,6 +18,8 @@
 struct file;
 struct nsproxy;
 struct pid;
+struct pid_namespace;
+struct task_struct;
 struct user_namespace;
 
 /**
@@ -60,6 +63,7 @@ struct nsexec {
 	struct user_namespace	*user_ns;
 	struct nsproxy		*ns;
 	struct pid		*init_pid;
+	kuid_t			init_uid;
 	spinlock_t		lock;		/* Guards nsexec lifecycle state */
 	wait_queue_head_t	waitq;
 	unsigned int		flags;
@@ -69,6 +73,8 @@ struct nsexec {
 #ifdef CONFIG_NSEXEC
 void nsexec_put(struct nsexec *c);
 bool nsexec_is_file(struct file *file);
+void nsexec_copy(struct pid *pid, struct nsexec *nsexec);
+void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 #else
 static inline void nsexec_put(struct nsexec *c)
 {
@@ -78,6 +84,15 @@ static inline bool nsexec_is_file(struct file *file)
 {
 	return false;
 }
+
+static inline void nsexec_copy(struct pid *pid, struct nsexec *nsexec)
+{
+}
+
+static inline void nsexec_exit(struct pid_namespace *pid_ns,
+				struct task_struct *tsk)
+{
+}
 #endif /* CONFIG_NSEXEC */
 
 #endif /* _LINUX_NSEXEC_H */
diff --git a/include/linux/pid_namespace.h b/include/linux/pid_namespace.h
index b20baaa7e62b..c62a5dc68c78 100644
--- a/include/linux/pid_namespace.h
+++ b/include/linux/pid_namespace.h
@@ -15,6 +15,7 @@
 #define MAX_PID_NS_LEVEL 32
 
 struct fs_pin;
+struct nsexec;
 
 #if defined(CONFIG_SYSCTL) && defined(CONFIG_MEMFD_CREATE)
 /* modes for vm.memfd_noexec sysctl */
@@ -45,6 +46,9 @@ struct pid_namespace {
 	struct user_namespace *user_ns;
 	struct ucounts *ucounts;
 	int reboot;	/* group exit code if this pidns was rebooted */
+#ifdef CONFIG_NSEXEC
+	struct nsexec *nsexec;
+#endif
 	struct ns_common ns;
 	struct work_struct	work;
 } __randomize_layout;
diff --git a/kernel/fork.c b/kernel/fork.c
index 77d6c8fc38c6..83c2f87aaf75 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -83,6 +83,7 @@
 #include <linux/fs_struct.h>
 #include <linux/magic.h>
 #include <linux/perf_event.h>
+#include <linux/nsexec.h>
 #include <linux/posix-timers.h>
 #include <linux/user-return-notifier.h>
 #include <linux/oom.h>
@@ -2584,6 +2585,9 @@ __latent_entropy struct task_struct *copy_process(
 	syscall_tracepoint_update(p);
 	write_unlock_irq(&tasklist_lock);
 
+	if (likely(p->pid) && thread_group_leader(p))
+		nsexec_copy(pid, NULL);
+
 	if (pidfile)
 		fd_install(pidfd, pidfile);
 
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index 299f42cd7292..b9fc8fdf9b5c 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -93,3 +93,44 @@ bool nsexec_is_file(struct file *file)
 {
 	return file->f_op == &nsexec_fops;
 }
+
+void nsexec_copy(struct pid *pid, struct nsexec *c)
+{
+	if (likely(!c || !is_child_reaper(pid)))
+		return;
+
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != NSEXEC_FORKING)
+			return;
+		refcount_inc(&c->usage);
+		ns_of_pid(pid)->nsexec = c;
+		WRITE_ONCE(c->init_pid, get_pid(pid));
+		WRITE_ONCE(c->state, NSEXEC_RUNNING);
+	}
+}
+
+void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk)
+{
+	struct nsexec *c = pid_ns->nsexec;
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
+		WRITE_ONCE(c->state, NSEXEC_DEAD);
+	}
+
+	pid_ns->nsexec = NULL;
+	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
+	nsexec_put(c);
+}
diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
index 127a5fd23e70..6b71d194e534 100644
--- a/kernel/pid_namespace.c
+++ b/kernel/pid_namespace.c
@@ -24,6 +24,7 @@
 #include <linux/sched/signal.h>
 #include <linux/idr.h>
 #include <linux/nstree.h>
+#include <linux/nsexec.h>
 #include <uapi/linux/wait.h>
 #include "pid_sysctl.h"
 
@@ -280,6 +281,7 @@ void zap_pid_ns_processes(struct pid_namespace *pid_ns)
 		current->signal->group_exit_code = pid_ns->reboot;
 
 	acct_exit_ns(pid_ns);
+	nsexec_exit(pid_ns, me);
 	return;
 }
 
-- 
2.47.3

