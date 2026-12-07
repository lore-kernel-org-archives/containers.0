Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618540;
	b=bLjfRBKlCByjKUvZPeH8nF9USFPA6A2bkGLY0OsgP9CP2MmXsAJ8Lbxq3JFZYrzsT0Mq
	 F8NHSvCDo5O3aJU8OgATblElXJRgQTXNBjJtIPUvGAht23YcVeBSD4gqGQrm/8xa+iy9X
	 8UBT/dTgVv1a86sUgwr9/QO6n/5bycfqT2EI7J9zEN4K0zvYbyS7YCJeaovx48U74eVWH
	 ZvrtQWHmzkmr/Qglzdq0Pk4/nYXMXVKlIBOHD6YDui2fe0CagPO3bBV2JdSN+eIBw0LnR
	 AW9STcAprbXM/9qghdReApOzMlvJeqR3at8Hm0Lbn21Q6zduJsJ+7zrGGjmB+9Z3sDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GAR5XOZ/d6rR/OP2xtMOIigL3N+k1hduLQQL6SNMUZw=;
	b=0CRmWd+dMaFMO9V6iGYpQgGxJfes+KpQX9JVkQ5a2bN7c0CYq++ll2UbjOi8BupXuSUK
	 dfmqNvhjKXWNrR2zVGGx/3v9+cejzA50BWVCIJFv0oKKGHPSYJVGTGXKc8JE+UbfOyaRC
	 JB06vcgLtVIn+OrnR2paNp++x/a0AK5EnDSXq4vL9/zIQ1FtPkTc6OjZL2zHk5dM/7JT7
	 XWiioJvMMLvNorUibr1w6388lNIPStVZRSU4FfnwDPwbzhO861tNn3BAWr0jbwVvDgm2v
	 n6OYZUZeCXFIV+J1k7nrodusuR4HANrNCkcGO6YysIgvNTJe09GqyiU0lJPZh3oQeAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNXG6KwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1384C60A3837;
	Mon,  7 Dec 2026 04:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNXG6KwS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B83531F00A07;
	Mon,  7 Dec 2026 04:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618539;
	bh=GAR5XOZ/d6rR/OP2xtMOIigL3N+k1hduLQQL6SNMUZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNXG6KwSfneGwo82fosnOf7TnAFgAoTEge7zJ+m5W181e+fhoR0OCjZLCEy8ZCWxn
	 yK9KErIPKhwVwmAQPUWD9TeRw5GMcFASoMFvMWGDKtD0jM/dmOypdSpPwxWv/0lrLg
	 YvjTahCNlCnIU4cmWdU+6Cg0rz1bhzLiK+56O5bWMuaGzfn3h82/sQDPtk7LF5KGOs
	 yh0MCIlgcieQ+7BalqZgpkgkxAHy0DwfsT2DPLGUHlun56o5F8CE/Tba9rolw07sJ6
	 D2Ez+dLZhDCWQrzoaMa8ScMYCr4JVhPkJiW7QYcmrXJGnPAizwgeeEST2NXTMQiFEP
	 IxntDjL+SZqcw==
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
Subject: [RFC PATCH v11 21/29] fork: Support CLONE_INTO_RUNFD in clone3()
Date: Mon,  7 Dec 2026 06:40:34 +0200
Message-ID: <20261207044042.3902629-22-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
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

Multithreaded userspace daemons cannot call setns(CLONE_NEWUSER) or
safely mutate process-wide filesystem state in place before spawning a
child into a target namespace set.

Add CLONE_INTO_RUNFD and struct clone_args.runfd
(CLONE_ARGS_SIZE_VER3) to spawn a child process directly into a run
whose root mount has been installed. Transition the run from
RUNFD_NEW through RUNFD_STARTING to RUNFD_RUNNING for the first
process so it becomes PID 1, serialize concurrent entrants on waitq
until bootstrap resolves, and admit subsequent callers into the running
PID namespace until teardown begins.

Derive child credentials from current, require CAP_SYS_ADMIN and
CAP_SYS_CHROOT in the target user namespace and an ancestor active PID
namespace, preserve caller umask, reset dumpability when exec_state
originates outside the target user namespace, commit time namespace vvar
mappings after copy_process() succeeds, and look up the live mount
namespace root. Call security_namespace_use() for each namespace of
the run that current is not a member of. Restrict companion flags to
CLONE_VFORK, CLONE_PIDFD, CLONE_PIDFD_AUTOKILL, CLONE_AUTOREAP,
CLONE_CLEAR_SIGHAND, CLONE_INTO_CGROUP, and CLONE_NNP.

Keep the post-allocation PIDNS_ADDING check under tasklist_lock: a
teardown scan between PID allocation and publication can miss the
child. For forks that cross into a different PID namespace, also
check the ancestors because the caller may not be visible to the scan.
For same-namespace forks, rely on fatal_signal_pending() for ancestor
teardown as before. Reuse the ancestor check in runfd.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/cred.h          |   3 +-
 include/linux/nsproxy.h       |   3 +-
 include/linux/pid_namespace.h |  10 ++
 include/linux/runfd.h         |  15 +++
 include/linux/sched/task.h    |   8 ++
 include/uapi/linux/sched.h    |   5 +
 kernel/cred.c                 |  19 ++-
 kernel/fork.c                 |  83 ++++++++++---
 kernel/nsproxy.c              |   8 +-
 kernel/runfd.c                | 211 +++++++++++++++++++++++++++++++++-
 10 files changed, 344 insertions(+), 21 deletions(-)

diff --git a/include/linux/cred.h b/include/linux/cred.h
index 49c26af37349..e44fce4f4e56 100644
--- a/include/linux/cred.h
+++ b/include/linux/cred.h
@@ -152,7 +152,8 @@ struct cred {
 
 extern void __put_cred(struct cred *);
 extern void exit_creds(struct task_struct *);
-extern int copy_creds(struct task_struct *, u64);
+int copy_creds(struct task_struct *tsk, u64 clone_flags,
+	       struct user_namespace *user_ns);
 extern const struct cred *get_task_cred(struct task_struct *);
 extern struct cred *cred_alloc_blank(void);
 extern struct cred *prepare_creds(void);
diff --git a/include/linux/nsproxy.h b/include/linux/nsproxy.h
index d611c40cb4ce..054880e192bb 100644
--- a/include/linux/nsproxy.h
+++ b/include/linux/nsproxy.h
@@ -96,7 +96,8 @@ static inline struct cred *nsset_cred(struct nsset *set)
 struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
 				      struct user_namespace *user_ns,
 				      struct fs_struct *new_fs);
-int copy_namespaces(u64 flags, struct task_struct *tsk);
+int copy_namespaces(u64 flags, struct task_struct *tsk,
+		    struct nsproxy *nsproxy);
 void switch_cred_namespaces(const struct cred *old, const struct cred *new);
 void exit_nsproxy_namespaces(struct task_struct *tsk);
 void get_cred_namespaces(struct task_struct *tsk);
diff --git a/include/linux/pid_namespace.h b/include/linux/pid_namespace.h
index 996293e832db..c41613f71bc6 100644
--- a/include/linux/pid_namespace.h
+++ b/include/linux/pid_namespace.h
@@ -57,6 +57,16 @@ extern struct pid_namespace init_pid_ns;
 
 #define PIDNS_ADDING (1U << 31)
 
+/* Check that @ns and all of its ancestors still accept new tasks. */
+static inline bool pidns_is_adding(const struct pid_namespace *ns)
+{
+	for (; ns; ns = ns->parent) {
+		if (!(READ_ONCE(ns->pid_allocated) & PIDNS_ADDING))
+			return false;
+	}
+	return true;
+}
+
 #ifdef CONFIG_PID_NS
 static inline struct pid_namespace *to_pid_ns(struct ns_common *ns)
 {
diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index f5213dee4db7..0fc221d6fc95 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -10,6 +10,7 @@
 #include <linux/types.h>
 
 struct file;
+struct kernel_clone_args;
 struct nsproxy;
 struct pid;
 struct pid_namespace;
@@ -27,6 +28,9 @@ long runfd_waitid(int upid, struct waitid_info *infop, int options,
 		  struct rusage *ru);
 int runfd_send_signal(struct file *file, int sig,
 		      struct siginfo __user *info, unsigned int flags);
+int runfd_prepare_fork(struct kernel_clone_args *args);
+int runfd_finish_fork(struct kernel_clone_args *args,
+		      struct task_struct *p);
 #else
 static inline bool runfd_is_file(struct file *file)
 {
@@ -59,6 +63,17 @@ static inline int runfd_send_signal(struct file *file, int sig,
 {
 	return -EBADF;
 }
+
+static inline int runfd_prepare_fork(struct kernel_clone_args *args)
+{
+	return -EINVAL;
+}
+
+static inline int runfd_finish_fork(struct kernel_clone_args *args,
+				    struct task_struct *p)
+{
+	return 0;
+}
 #endif /* CONFIG_RUNFD */
 
 #endif /* _LINUX_RUNFD_H */
diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index 90ed5bc3c7af..111be54e41e8 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -16,6 +16,9 @@ struct task_struct;
 struct rusage;
 union thread_union;
 struct css_set;
+struct file;
+struct nsproxy;
+struct user_namespace;
 
 /* All the bits taken by the old clone syscall. */
 #define CLONE_LEGACY_FLAGS 0xffffffffULL
@@ -39,11 +42,16 @@ struct kernel_clone_args {
 	/* Number of elements in *set_tid */
 	size_t set_tid_size;
 	int cgroup;
+	int run_fd;
 	int idle;
 	int (*fn)(void *);
 	void *fn_arg;
 	struct cgroup *cgrp;
 	struct css_set *cset;
+	struct file *run_file;
+	struct nsproxy *nsproxy;
+	struct user_namespace *user_ns;
+	bool run_bootstrapping;
 	unsigned int kill_seq;
 };
 
diff --git a/include/uapi/linux/sched.h b/include/uapi/linux/sched.h
index 19ffeba89428..2f847077afaf 100644
--- a/include/uapi/linux/sched.h
+++ b/include/uapi/linux/sched.h
@@ -40,6 +40,7 @@
 #define CLONE_NNP		(1ULL << 35) /* Set no_new_privs on child. */
 #define CLONE_PIDFD_AUTOKILL	(1ULL << 36) /* Kill child when clone pidfd closes. */
 #define CLONE_EMPTY_MNTNS	(1ULL << 37) /* Create an empty mount namespace. */
+#define CLONE_INTO_RUNFD	(1ULL << 38) /* Clone into a run. */
 
 /*
  * cloning flags intersect with CSIGNAL so can be used with unshare and clone3
@@ -94,6 +95,8 @@
  *                kernel's limit of nested PID namespaces.
  * @cgroup:       If CLONE_INTO_CGROUP is specified set this to
  *                a file descriptor for the cgroup.
+ * @runfd:        If CLONE_INTO_RUNFD is specified set this to
+ *                a file descriptor for the run.
  *
  * The structure is versioned by size and thus extensible.
  * New struct members must go at the end of the struct and
@@ -111,12 +114,14 @@ struct clone_args {
 	__aligned_u64 set_tid;
 	__aligned_u64 set_tid_size;
 	__aligned_u64 cgroup;
+	__aligned_u64 runfd;
 };
 #endif
 
 #define CLONE_ARGS_SIZE_VER0 64 /* sizeof first published struct */
 #define CLONE_ARGS_SIZE_VER1 80 /* sizeof second published struct */
 #define CLONE_ARGS_SIZE_VER2 88 /* sizeof third published struct */
+#define CLONE_ARGS_SIZE_VER3 96 /* sizeof fourth published struct */
 
 /*
  * Scheduling policies
diff --git a/kernel/cred.c b/kernel/cred.c
index d01df40a9a38..920970e07b1f 100644
--- a/kernel/cred.c
+++ b/kernel/cred.c
@@ -12,6 +12,7 @@
 #include <linux/slab.h>
 #include <linux/sched.h>
 #include <linux/sched/coredump.h>
+#include <linux/sched/exec_state.h>
 #include <linux/key.h>
 #include <linux/keyctl.h>
 #include <linux/init_task.h>
@@ -19,6 +20,7 @@
 #include <linux/binfmts.h>
 #include <linux/cn_proc.h>
 #include <linux/uidgid.h>
+#include <linux/user_namespace.h>
 
 #if 0
 #define kdebug(FMT, ...)						\
@@ -260,7 +262,8 @@ struct cred *prepare_exec_creds(void)
  * The new process gets the current process's subjective credentials as its
  * objective and subjective credentials
  */
-int copy_creds(struct task_struct *p, u64 clone_flags)
+int copy_creds(struct task_struct *p, u64 clone_flags,
+	       struct user_namespace *user_ns)
 {
 	struct cred *new;
 	int ret;
@@ -287,6 +290,20 @@ int copy_creds(struct task_struct *p, u64 clone_flags)
 	if (!new)
 		return -ENOMEM;
 
+	if (user_ns) {
+		struct task_exec_state *exec_state;
+
+		if (new->user_ns != user_ns) {
+			ret = install_user_ns_cred(new, user_ns);
+			if (ret < 0)
+				goto error_put;
+		}
+		exec_state = rcu_dereference_protected(p->exec_state, true);
+		if (exec_state->user_ns != user_ns)
+			WRITE_ONCE(exec_state->dumpable,
+				   READ_ONCE(suid_dumpable));
+	}
+
 	if (clone_flags & CLONE_NEWUSER) {
 		ret = create_user_ns(new);
 		if (ret < 0)
diff --git a/kernel/fork.c b/kernel/fork.c
index 46032e74e629..29e63c016c8e 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -65,6 +65,7 @@
 #include <linux/rcupdate.h>
 #include <linux/ptrace.h>
 #include <linux/mount.h>
+#include <linux/mnt_namespace.h>
 #include <linux/audit.h>
 #include <linux/memcontrol.h>
 #include <linux/ftrace.h>
@@ -1617,8 +1618,9 @@ enum copy_fs_flags_t {
 };
 
 static int copy_fs(u64 clone_flags, struct task_struct *tsk,
-		   enum copy_fs_flags_t flags)
+		   enum copy_fs_flags_t flags, struct nsproxy *nsproxy)
 {
+	struct path root __free(path_put) = {};
 	struct fs_struct *fs;
 
 	/*
@@ -1635,6 +1637,12 @@ static int copy_fs(u64 clone_flags, struct task_struct *tsk,
 		fs = userspace_init_fs;
 	} else if (flags & COPY_FS_IDLE) {
 		fs = &init_fs;
+	} else if (nsproxy) {
+		int err = mnt_ns_get_root(nsproxy->mnt_ns, &root);
+
+		if (err)
+			return err;
+		fs = &init_fs;
 	} else {
 		fs = current->fs;
 		VFS_WARN_ON_ONCE(current->fs != current->real_fs);
@@ -1655,6 +1663,11 @@ static int copy_fs(u64 clone_flags, struct task_struct *tsk,
 	tsk->real_fs = tsk->fs = copy_fs_struct(fs);
 	if (!tsk->fs)
 		return -ENOMEM;
+	if (nsproxy) {
+		tsk->fs->umask = READ_ONCE(current->fs->umask);
+		set_fs_root(tsk->fs, &root);
+		set_fs_pwd(tsk->fs, &root);
+	}
 	return 0;
 }
 
@@ -2019,6 +2032,7 @@ __latent_entropy struct task_struct *copy_process(
 {
 	int pidfd = -1, retval;
 	struct task_struct *p;
+	struct pid_namespace *pid_ns;
 	struct multiprocess_signals delayed;
 	struct file *pidfile = NULL;
 	const u64 clone_flags = args->flags;
@@ -2170,7 +2184,7 @@ __latent_entropy struct task_struct *copy_process(
 #ifdef CONFIG_PROVE_LOCKING
 	DEBUG_LOCKS_WARN_ON(!p->softirqs_enabled);
 #endif
-	retval = copy_creds(p, clone_flags);
+	retval = copy_creds(p, clone_flags, args->user_ns);
 	if (retval < 0)
 		goto bad_fork_free;
 
@@ -2301,7 +2315,7 @@ __latent_entropy struct task_struct *copy_process(
 		goto bad_fork_cleanup_semundo;
 	retval = copy_fs(clone_flags, p,
 			 (args->umh ? COPY_FS_UMH : 0) |
-			 (args->idle ? COPY_FS_IDLE : 0));
+			 (args->idle ? COPY_FS_IDLE : 0), args->nsproxy);
 	if (retval)
 		goto bad_fork_cleanup_semundo;
 	retval = copy_sighand(clone_flags, p);
@@ -2316,7 +2330,7 @@ __latent_entropy struct task_struct *copy_process(
 	retval = user_events_fork(p, clone_flags);
 	if (retval)
 		goto bad_fork_cleanup_mm;
-	retval = copy_namespaces(clone_flags, p);
+	retval = copy_namespaces(clone_flags, p, args->nsproxy);
 	if (retval)
 		goto bad_fork_cleanup_user_events;
 	retval = copy_io(clone_flags, p);
@@ -2488,15 +2502,25 @@ __latent_entropy struct task_struct *copy_process(
 	rseq_fork(p, clone_flags);
 
 	/*
-	 * If zap_pid_ns_processes() was called after alloc_pid(), the new
-	 * child missed SIGKILL.  If current is not in the same namespace,
-	 * we can't rely on fatal_signal_pending() below.
+	 * The teardown scan holds tasklist_lock for read. If it already
+	 * ran after alloc_pid(), it missed the child. In a same-namespace
+	 * fork, SIGKILL to current covers teardown of any ancestor. When
+	 * crossing into another namespace, current may not be visible to
+	 * the scan, so also check the child's ancestors before publishing it.
 	 */
-	if (unlikely(!(ns_of_pid(pid)->pid_allocated & PIDNS_ADDING))) {
+	pid_ns = ns_of_pid(pid);
+	if (unlikely(!(READ_ONCE(pid_ns->pid_allocated) & PIDNS_ADDING) ||
+		     (pid_ns->parent && pid_ns != task_active_pid_ns(current) &&
+		      !pidns_is_adding(pid_ns->parent)))) {
 		retval = -ENOMEM;
 		goto bad_fork_core_free;
 	}
 
+	if (unlikely(args->run_bootstrapping && !is_child_reaper(pid))) {
+		retval = -EBUSY;
+		goto bad_fork_core_free;
+	}
+
 	/* Let kill terminate clone/fork in the middle */
 	if (fatal_signal_pending(current)) {
 		retval = -EINTR;
@@ -2531,10 +2555,8 @@ __latent_entropy struct task_struct *copy_process(
 			init_task_pid(p, PIDTYPE_SID, task_session(current));
 
 			if (is_child_reaper(pid)) {
-				struct pid_namespace *ns = ns_of_pid(pid);
-
-				ASSERT_EXCLUSIVE_WRITER(ns->child_reaper);
-				WRITE_ONCE(ns->child_reaper, p);
+				ASSERT_EXCLUSIVE_WRITER(pid_ns->child_reaper);
+				WRITE_ONCE(pid_ns->child_reaper, p);
 				p->signal->flags |= SIGNAL_UNKILLABLE;
 			}
 			p->signal->shared_pending.signal = delayed.signal;
@@ -2573,7 +2595,7 @@ __latent_entropy struct task_struct *copy_process(
 	write_unlock_irq(&tasklist_lock);
 
 	if (likely(p->pid) && thread_group_leader(p))
-		runfd_copy(pid, NULL);
+		runfd_copy(pid, args->run_file);
 
 	if (pidfile)
 		fd_install(pidfd, pidfile);
@@ -2780,6 +2802,13 @@ pid_t kernel_clone(struct kernel_clone_args *args)
 	if (!valid_signal(args->exit_signal))
 		return -EINVAL;
 
+	if (unlikely(clone_flags & CLONE_INTO_RUNFD)) {
+		int err = runfd_prepare_fork(args);
+
+		if (err)
+			return err;
+	}
+
 	/*
 	 * Determine whether and which event to report to ptracer.  When
 	 * called from kernel_thread or CLONE_UNTRACED is explicitly
@@ -2801,6 +2830,13 @@ pid_t kernel_clone(struct kernel_clone_args *args)
 	p = copy_process(NULL, trace, NUMA_NO_NODE, args);
 	add_latent_entropy();
 
+	if (unlikely(clone_flags & CLONE_INTO_RUNFD)) {
+		int err = runfd_finish_fork(args, p);
+
+		if (err)
+			return err;
+	}
+
 	if (IS_ERR(p))
 		return PTR_ERR(p);
 
@@ -2958,7 +2994,9 @@ static noinline int copy_clone_args_from_user(struct kernel_clone_args *kargs,
 		     CLONE_ARGS_SIZE_VER1);
 	BUILD_BUG_ON(offsetofend(struct clone_args, cgroup) !=
 		     CLONE_ARGS_SIZE_VER2);
-	BUILD_BUG_ON(sizeof(struct clone_args) != CLONE_ARGS_SIZE_VER2);
+	BUILD_BUG_ON(offsetofend(struct clone_args, runfd) !=
+		     CLONE_ARGS_SIZE_VER3);
+	BUILD_BUG_ON(sizeof(struct clone_args) != CLONE_ARGS_SIZE_VER3);
 
 	if (unlikely(usize > PAGE_SIZE))
 		return -E2BIG;
@@ -2988,6 +3026,10 @@ static noinline int copy_clone_args_from_user(struct kernel_clone_args *kargs,
 	    (args.cgroup > INT_MAX || usize < CLONE_ARGS_SIZE_VER2))
 		return -EINVAL;
 
+	if ((args.flags & CLONE_INTO_RUNFD) &&
+	    (args.runfd > INT_MAX || usize < CLONE_ARGS_SIZE_VER3))
+		return -EINVAL;
+
 	*kargs = (struct kernel_clone_args){
 		.flags		= args.flags,
 		.pidfd		= u64_to_user_ptr(args.pidfd),
@@ -2999,6 +3041,7 @@ static noinline int copy_clone_args_from_user(struct kernel_clone_args *kargs,
 		.tls		= args.tls,
 		.set_tid_size	= args.set_tid_size,
 		.cgroup		= args.cgroup,
+		.run_fd		= args.runfd,
 	};
 
 	if (args.set_tid &&
@@ -3039,13 +3082,19 @@ static inline bool clone3_stack_valid(struct kernel_clone_args *kargs)
 	return true;
 }
 
+#define CLONE_INTO_RUNFD_FLAGS \
+	(CLONE_INTO_RUNFD | CLONE_VFORK | CLONE_PIDFD | \
+	 CLONE_CLEAR_SIGHAND | CLONE_INTO_CGROUP | CLONE_AUTOREAP | \
+	 CLONE_NNP | CLONE_PIDFD_AUTOKILL)
+
 static bool clone3_args_valid(struct kernel_clone_args *kargs)
 {
 	/* Verify that no unknown flags are passed along. */
 	if (kargs->flags &
 	    ~(CLONE_LEGACY_FLAGS | CLONE_CLEAR_SIGHAND |
 	      CLONE_INTO_CGROUP | CLONE_AUTOREAP | CLONE_NNP |
-	      CLONE_PIDFD_AUTOKILL | CLONE_EMPTY_MNTNS))
+	      CLONE_PIDFD_AUTOKILL | CLONE_EMPTY_MNTNS |
+	      CLONE_INTO_RUNFD))
 		return false;
 
 	/*
@@ -3063,6 +3112,10 @@ static bool clone3_args_valid(struct kernel_clone_args *kargs)
 	    kargs->exit_signal)
 		return false;
 
+	if ((kargs->flags & CLONE_INTO_RUNFD) &&
+	    (kargs->flags & ~CLONE_INTO_RUNFD_FLAGS))
+		return false;
+
 	if (!clone3_stack_valid(kargs))
 		return false;
 
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 3c4161515c3c..593260aea858 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -166,12 +166,18 @@ struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
  * called from clone.  This now handles copy for nsproxy and all
  * namespaces therein.
  */
-int copy_namespaces(u64 flags, struct task_struct *tsk)
+int copy_namespaces(u64 flags, struct task_struct *tsk,
+		    struct nsproxy *nsproxy)
 {
 	struct nsproxy *old_ns = tsk->nsproxy;
 	struct user_namespace *user_ns = task_cred_xxx(tsk, user_ns);
 	struct nsproxy *new_ns;
 
+	if (nsproxy) {
+		get_nsproxy(nsproxy);
+		tsk->nsproxy = nsproxy;
+		return 0;
+	}
 	if (likely(!(flags & (CLONE_NS_ALL & ~CLONE_NEWUSER)))) {
 		if ((flags & CLONE_VM) ||
 		    likely(old_ns->time_ns_for_children == old_ns->time_ns)) {
diff --git a/kernel/runfd.c b/kernel/runfd.c
index a8df3d78534a..6758bf7ce280 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -21,6 +21,7 @@
 #include <linux/file.h>
 #include <linux/freezer.h>
 #include <linux/fs.h>
+#include <linux/fs_struct.h>
 #include <linux/anon_inodes.h>
 #include <linux/runfd.h>
 #include <linux/sched/signal.h>
@@ -186,6 +187,12 @@ static long runfd_get_nsfd(struct run *run, unsigned long nstype)
 	return open_namespace(ns);
 }
 
+static bool runfd_may_use_ns(struct ns_common *ns)
+{
+	return is_current_namespace(ns) ||
+	       ns_capable(ns->ops->owner(ns), CAP_SYS_ADMIN);
+}
+
 static long runfd_share_nsfd(struct run *c, unsigned long arg)
 {
 	struct ns_common *old_time_children = NULL;
@@ -219,8 +226,7 @@ static long runfd_share_nsfd(struct run *c, unsigned long arg)
 
 	if (!ns_capable(c->user_ns, CAP_SYS_ADMIN))
 		return -EPERM;
-	if (!is_current_namespace(ns) &&
-	    !ns_capable(ns->ops->owner(ns), CAP_SYS_ADMIN))
+	if (!runfd_may_use_ns(ns))
 		return -EPERM;
 
 	ret = security_namespace_use(ns);
@@ -658,3 +664,204 @@ SYSCALL_DEFINE1(runfd, unsigned int, flags)
 
 	return fd;
 }
+
+/**
+ * DOC: CLONE_INTO_RUNFD
+ *
+ * Passing ``CLONE_INTO_RUNFD`` in ``struct clone_args.flags`` (with
+ * ``size >= CLONE_ARGS_SIZE_VER3``) spawns the child into the run identified
+ * by ``struct clone_args.runfd`` once ``"/"`` is mounted in its mount
+ * namespace. The first caller bootstraps PID 1 while concurrent bootstrap
+ * callers wait killably; subsequent callers join the running PID namespace
+ * until teardown begins.
+ *
+ * Requires ``CAP_SYS_ADMIN`` and ``CAP_SYS_CHROOT`` in the target user
+ * namespace (plus ``CAP_SYS_CHROOT`` in the caller's user namespace when
+ * chrooted), membership or ``CAP_SYS_ADMIN`` in the owning user namespace of
+ * any shared namespaces, and an ancestor active PID namespace. May be combined
+ * with ``CLONE_VFORK``, ``CLONE_PIDFD``, ``CLONE_PIDFD_AUTOKILL``,
+ * ``CLONE_AUTOREAP``, ``CLONE_CLEAR_SIGHAND``, ``CLONE_INTO_CGROUP``, and
+ * ``CLONE_NNP``.
+ *
+ * When ``current`` is outside the run's user namespace, the child's
+ * credentials are copied from ``current`` and installed into the run's
+ * user namespace with capabilities recomputed as in ``setns(CLONE_NEWUSER)``,
+ * retaining ``current``'s kernel UID, GID, and supplementary groups as mapped
+ * there.
+ *
+ * Other flags are rejected with ``-EINVAL``, including ``CLONE_VM``,
+ * ``CLONE_FILES``, ``CLONE_FS``, and ``CLONE_SIGHAND``, so the child never
+ * shares mutable task state with the caller. Fails with ``-ENOENT`` while
+ * ``"/"`` is not mounted.
+ * Whenever the caller's ``exec_state`` originates outside the run's user
+ * namespace, the child keeps ``exec_state->user_ns`` in that outer user
+ * namespace and resets dumpability to ``suid_dumpable``; until ``execve()``,
+ * ``ptrace_may_access()`` checks ``CAP_SYS_PTRACE`` against the outer user
+ * namespace, preventing processes already running inside the run from
+ * tracing the child or accessing ``/proc/<pid>/{exe,mem,fd}``.
+ */
+static void runfd_abort(struct run *run)
+{
+	scoped_guard(spinlock, &run->lock) {
+		if (run->state == RUNFD_STARTING)
+			WRITE_ONCE(run->state, RUNFD_NEW);
+	}
+	wake_up_all(&run->waitq);
+}
+
+static int runfd_check_namespaces(struct run *run)
+{
+	struct nsproxy *ns = run->ns;
+
+	if (!runfd_may_use_ns(to_ns_common(ns->cgroup_ns)) ||
+	    !runfd_may_use_ns(to_ns_common(ns->ipc_ns)) ||
+	    !runfd_may_use_ns(to_ns_common(ns->uts_ns)) ||
+	    !runfd_may_use_ns(to_ns_common(ns->net_ns)))
+		return -EPERM;
+#ifdef CONFIG_TIME_NS
+	if (!runfd_may_use_ns(to_ns_common(ns->time_ns)))
+		return -EPERM;
+#endif
+	return 0;
+}
+
+static int runfd_check_namespace_use(struct run *run)
+{
+	struct nsproxy *ns = run->ns;
+	struct ns_common *namespaces[] = {
+		to_ns_common(run->user_ns),
+		from_mnt_ns(ns->mnt_ns),
+		to_ns_common(ns->pid_ns_for_children),
+		to_ns_common(ns->cgroup_ns),
+		to_ns_common(ns->ipc_ns),
+		to_ns_common(ns->uts_ns),
+		to_ns_common(ns->net_ns),
+#ifdef CONFIG_TIME_NS
+		to_ns_common(ns->time_ns),
+#endif
+	};
+	size_t i;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(namespaces); i++) {
+		if (is_current_namespace(namespaces[i]))
+			continue;
+
+		ret = security_namespace_use(namespaces[i]);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+int runfd_prepare_fork(struct kernel_clone_args *args)
+{
+	struct file *file __free(fput) = fget(args->run_fd);
+	struct pid_namespace *pid_ns;
+	bool bootstrapping = false;
+	struct run *run;
+	int ret;
+
+	if (!file)
+		return -EBADF;
+	if (!runfd_is_file(file))
+		return -EINVAL;
+
+	run = file->private_data;
+	if (!ns_capable(run->user_ns, CAP_SYS_ADMIN) ||
+	    !ns_capable(run->user_ns, CAP_SYS_CHROOT))
+		return -EPERM;
+	if (current_chrooted() && !ns_capable(current_user_ns(), CAP_SYS_CHROOT))
+		return -EPERM;
+
+	pid_ns = run->ns->pid_ns_for_children;
+	if (!pidns_is_ancestor(pid_ns, task_active_pid_ns(current)))
+		return -EXDEV;
+
+	for (;;) {
+		bool wait = false;
+
+		scoped_guard(spinlock, &run->lock) {
+			switch (run->state) {
+			case RUNFD_NEW:
+				if (!pidns_is_adding(pid_ns))
+					return -ESRCH;
+				if (READ_ONCE(pid_ns->child_reaper))
+					return -EBUSY;
+				WRITE_ONCE(run->state, RUNFD_STARTING);
+				bootstrapping = true;
+				break;
+			case RUNFD_STARTING:
+				wait = true;
+				break;
+			case RUNFD_RUNNING:
+				if (!pidns_is_adding(pid_ns))
+					return -ESRCH;
+				break;
+			case RUNFD_DEAD:
+				return -ESRCH;
+			}
+		}
+		if (!wait)
+			break;
+
+		ret = wait_event_killable(run->waitq,
+					  READ_ONCE(run->state) !=
+					  RUNFD_STARTING);
+		if (ret)
+			return ret;
+	}
+
+	ret = runfd_check_namespaces(run);
+	if (ret)
+		goto err_forking;
+
+	ret = runfd_check_namespace_use(run);
+	if (ret)
+		goto err_forking;
+
+	args->run_file = no_free_ptr(file);
+	args->nsproxy = run->ns;
+	args->user_ns = run->user_ns;
+	args->run_bootstrapping = bootstrapping;
+	return 0;
+
+err_forking:
+	if (bootstrapping)
+		runfd_abort(run);
+	return ret;
+}
+
+int runfd_finish_fork(struct kernel_clone_args *args,
+		      struct task_struct *p)
+{
+	struct file *file __free(fput) = args->run_file;
+	struct run *run = file->private_data;
+	struct pid_namespace *pid_ns = run->ns->pid_ns_for_children;
+	int ret;
+
+	args->run_file = NULL;
+	args->nsproxy = NULL;
+	args->user_ns = NULL;
+	if (!IS_ERR(p)) {
+		if (args->run_bootstrapping)
+			wake_up_all(&run->waitq);
+		if (current->nsproxy->time_ns != run->ns->time_ns)
+			timens_commit(p, run->ns->time_ns);
+		return 0;
+	}
+
+	ret = PTR_ERR(p);
+	if (args->run_bootstrapping) {
+		runfd_abort(run);
+		if (ret == -EINVAL && !args->set_tid_size &&
+		    (READ_ONCE(pid_ns->child_reaper) ||
+		     (READ_ONCE(pid_ns->pid_allocated) & ~PIDNS_ADDING)))
+			ret = -EBUSY;
+	}
+	if ((ret == -ENOMEM || ret == -EBUSY) &&
+	    !pidns_is_adding(pid_ns))
+		return -ESRCH;
+
+	return ret;
+}
-- 
2.47.3

