Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741169;
	b=ltgCoKlS4fq5h5+bidtp4/qJyZuFktWnOOhbpHsVqqbM7jBrLpyJyxh1bI0EwMJ6BlPN
	 qf7jZAN7rxjb4e9CNzmXVH0i2d9ogLlRDyDi/pNkedaxCOELYO/l3kWyaXKat05nmMtaQ
	 VKY7B9/jV2xWlhOu6tfYtO9jjMsjqfCm2G72LNV0bSlHma5OyFEXOfXJCsPLUrsiyuaiF
	 so/5CD2cGCTO/DYz8zratysiZSSR9PV5Hf5zWQmjfBUAbWpUSkFVJ1meMLiJMyypxacWu
	 pisz2ZwUGV3vGC+0p6o25QYI0YeuY5iNngZEaXzbCGvkbdPMoUTprQAl0CsrV86LWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B0L9I54WGHUO9hYpCVSp5SXac2L1cyHjm9iRg1h1yhQ=;
	b=KmXV9bAdKOUEaLqf8xIuXyaT7+Rzv2y1HMK+SBXsXZTvl6u2jp1RgNCNklIpsSeA9933
	 aEbv/sYQoYKcZYvbNyLughrjWhBGSyo+xUEUJ2fpR5RSQIS/NKFTx7Phtf2pdYnrQirCW
	 pQRXSV6HuXBiEBrveYwhQ0fQtgWQds8fxBeiRSFV2wWIP5e9IsGOISpYoIJXhQ923WlbP
	 UfGvdyZt4t2npy8OJOlSGnjKq+cg8cuepQ51KG7oOnwj9nldfyCIIyUNJObS7cyi9DCK7
	 zyfVGKIwHnqc+7jtc2ZVxK1AAIy1y5xF8xNGSiKzm7YHbO0oloJkS8fRDyft8JQ/r6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRQ5NyZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B4279606A31D;
	Tue,  8 Dec 2026 14:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRQ5NyZU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A78B51F00A15;
	Tue,  8 Dec 2026 14:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741169;
	bh=B0L9I54WGHUO9hYpCVSp5SXac2L1cyHjm9iRg1h1yhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZRQ5NyZUX31SKetllTweFQADax2fW2z0WNPEGzLkDqCGASAVwNphMGAvu17jSSHPv
	 9xL7JcPZdHjivbi3Arv1kXmA+RXkdGmEX4EofrNFnluic9Mr30LZ2bZMbQdbBUUbR4
	 AQ2d0lcl7+gC9w3B3aRs6LkHggHkKOEzSgOE/pQTOaKpzKhT6+B74cWeys7nOfh6zx
	 rsT25aIj9WR3Gmj1H4OLqlkYTYNNsk25Wvces6Kapid1wgcQuXM/yREJSsSPNN6dVL
	 h+QxxNvj6/JO8HlIOd/9UZ9VYiGlpmSaJjZiibD5AL+D+uf/KDeYlF8QjLBgAYJBxu
	 B9a10h7Qcg14Q==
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
Subject: [RFC PATCH v12 15/30] runfd: Track init lifecycle via copy_process() and pid_namespace
Date: Tue,  8 Dec 2026 16:44:45 +0200
Message-ID: <20261208144501.1176622-16-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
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
and capture its exit status once all processes in the run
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
 include/linux/runfd.h         | 13 +++++++++++
 kernel/fork.c                 |  4 ++++
 kernel/pid_namespace.c        |  2 ++
 kernel/runfd.c                | 42 +++++++++++++++++++++++++++++++++++
 5 files changed, 65 insertions(+)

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
index 57fe336b2cb8..efa34301d324 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -12,14 +12,27 @@
 struct file;
 struct nsproxy;
 struct pid;
+struct pid_namespace;
+struct task_struct;
 
 #ifdef CONFIG_RUNFD
 bool runfd_is_file(struct file *file);
+void runfd_copy(struct pid *pid, struct file *file);
+void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 #else
 static inline bool runfd_is_file(struct file *file)
 {
 	return false;
 }
+
+static inline void runfd_copy(struct pid *pid, struct file *file)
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
index 487408d6db36..c2baa597415e 100644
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
@@ -2575,6 +2576,9 @@ __latent_entropy struct task_struct *copy_process(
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
index 30e8f0592929..320e7b7c4a97 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -141,3 +141,45 @@ bool runfd_is_file(struct file *file)
 {
 	return file->f_op == &runfd_fops;
 }
+
+void runfd_copy(struct pid *pid, struct file *file)
+{
+	struct run *c;
+
+	if (likely(!file || !is_child_reaper(pid)))
+		return;
+
+	c = file->private_data;
+
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != RUNFD_STARTING)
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
+	int status;
+
+	if (!c)
+		return;
+
+	leader = tsk->group_leader;
+	status = (tsk->signal->flags & SIGNAL_GROUP_EXIT) ?
+		 tsk->signal->group_exit_code : leader->exit_code;
+
+	scoped_guard(spinlock, &c->lock) {
+		c->exit_code = status;
+		WRITE_ONCE(c->state, RUNFD_DEAD);
+	}
+
+	pid_ns->run = NULL;
+	__wake_up(&c->waitq, TASK_NORMAL, 0, poll_to_key(EPOLLHUP));
+	runfd_put(c);
+}
-- 
2.47.3

