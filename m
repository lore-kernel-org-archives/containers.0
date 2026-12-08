Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741166;
	b=bZa5ZJjiA21gx9fHzf7Bunx5aGe36fiRWYO7KUW0Jbg1XlUZi8VlGzFib9E5AMKOXkms
	 4BYYCBkzki+buyYW2IzSfZYUAmrv0BdHTnRdIE4Gtz5pohhjwxduyvTPM+tn3H9276wwn
	 xNjfo9B7Prm4cjpzrsB8QeJnwRTuNlBrbcN7VqKW3hJg4JqfBn2q3IIKqTiw24gG4yiVs
	 BrHgDanYoxkY08osmE8iklcjpRuKfljqgBFfkhbvHA2g47+Whei54b643JaxYTsRwbB9d
	 PTYgEO6cE3LIjMF8Vdu1RyWuQKfNTlVftBaIrWFCopyQ2smizH8Ojkpg4GfaR2nCd1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GuVKyjxIA0g+raATemWaHVsork/FHdM4JcRrvuG9BhY=;
	b=M2w6J9ztCTMB5/0+Ozn4WyBqlyGi+zKk56CfCaKYlRankzxdo0/BqFpXjExjRUwIuNR1
	 rpo1L8bHqQkm/klZgAJ14Dsu2qeNPsRWoRoePC3iMLj4h9Aj2rd+v6GSN/2lxep93Mh/u
	 IIMKxaa5rG5/ReF4qZJCc6Wg55/Kzs3DRdzqWDj2Fz0kev1YVTaiqSmJX1cg4CaWsB3SX
	 O6tzScoRt69hgf46GgB5nevTKAUopGs2UmWZfkW3IvMbtaHUbh4fRRPBwjosH1ZrBscPH
	 NJJyB7XTCBoOzcWn5Of73novBDFdjoHw3o6LNO+sxEkWtDr/JZMIOz9WPDWxa3rP1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g34Gi/Fu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1299D606A339;
	Tue,  8 Dec 2026 14:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g34Gi/Fu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D2EB31F0092B;
	Tue,  8 Dec 2026 14:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741165;
	bh=GuVKyjxIA0g+raATemWaHVsork/FHdM4JcRrvuG9BhY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g34Gi/FuEDY53cs14YZpxQKMWGEv7gBFqoeblMdtEkbAOIBcsjWASCLr9eGTmCY73
	 w0GDRtPQ1wGeS5T4lwP1wuKtsgX9YJnZrAAZvkpclQelWEE5+c21MLsMdjW05dMpKK
	 L5aox05qOusR0JxTiKxBOWW/XLmvvAVn6l1zG805CCykICSFlBFeI5lj5Kw7R+tWOD
	 aZT86MqPP+nQf+CXTHAl99r8omH7HRLMe4WhpVEiYPDrSj0yHd7YxoqXqRO1H2QVTn
	 WlxjLHLY83TBTV7jPFy7hU6xjEl08WFD8llld6rP0G+QtSuLgfQ/5GCwvvHMFCBHS6
	 xmJvyT9jFKlCA==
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
Subject: [RFC PATCH v12 14/30] runfd: Add core infrastructure
Date: Tue,  8 Dec 2026 16:44:44 +0200
Message-ID: <20261208144501.1176622-15-jarkko@kernel.org>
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

Linux namespaces can be created and entered individually, but userspace
orchestrators lack a single control object that binds a full detached
namespace set and an init process lifecycle behind a pollable file
descriptor. Because this object manages process lifecycle, wait and
signal delivery, VFS mount delegation, and LSM state rather than
representing an nsfs namespace entity, model it as a distinct run
abstraction.

Add struct run, its lifecycle states, reference counting, uAPI
flags, and anonymous inode file operations under CONFIG_RUNFD. Drop
active and passive namespace references on final release, send SIGKILL
to the run init thread group on final file release when
RUNFD_AUTOKILL is set, and report POLLHUP from poll() once the run reaches
RUNFD_DEAD.

Make the existing clone3() architecture opt-out visible to Kconfig.
Do not offer RUNFD on architectures that cannot start its init.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 arch/Kconfig                      |   5 ++
 arch/hexagon/Kconfig              |   1 +
 arch/hexagon/include/asm/unistd.h |   2 -
 arch/sh/Kconfig                   |   1 +
 arch/sh/include/asm/unistd.h      |   2 -
 include/linux/runfd.h             |  25 ++++++
 include/uapi/linux/runfd.h        |  23 +++++
 init/Kconfig                      |  11 +++
 kernel/Makefile                   |   2 +
 kernel/fork.c                     |   2 +-
 kernel/runfd.c                    | 143 ++++++++++++++++++++++++++++++
 11 files changed, 212 insertions(+), 5 deletions(-)
 create mode 100644 include/linux/runfd.h
 create mode 100644 include/uapi/linux/runfd.h
 create mode 100644 kernel/runfd.c

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..196d5a4e972d 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -1457,6 +1457,11 @@ config CLONE_BACKWARDS3
 	  Architecture has tls passed as the 3rd argument of clone(2),
 	  not the 5th one.
 
+config ARCH_BROKEN_SYS_CLONE3
+	bool
+	help
+	  Select if the architecture lacks a working clone3() entry point.
+
 config ODD_RT_SIGACTION
 	bool
 	help
diff --git a/arch/hexagon/Kconfig b/arch/hexagon/Kconfig
index b48491140013..adb9058837c7 100644
--- a/arch/hexagon/Kconfig
+++ b/arch/hexagon/Kconfig
@@ -5,6 +5,7 @@ comment "Linux Kernel Configuration for Hexagon"
 config HEXAGON
 	def_bool y
 	select ARCH_32BIT_OFF_T
+	select ARCH_BROKEN_SYS_CLONE3
 	select ARCH_HAS_DELAY_TIMER
 	select ARCH_HAS_SYNC_DMA_FOR_DEVICE
 	select ARCH_NO_PREEMPT
diff --git a/arch/hexagon/include/asm/unistd.h b/arch/hexagon/include/asm/unistd.h
index 1f462bade75c..f3db057adef3 100644
--- a/arch/hexagon/include/asm/unistd.h
+++ b/arch/hexagon/include/asm/unistd.h
@@ -5,6 +5,4 @@
 #define __ARCH_WANT_SYS_VFORK
 #define __ARCH_WANT_SYS_FORK
 
-#define __ARCH_BROKEN_SYS_CLONE3
-
 #include <uapi/asm/unistd.h>
diff --git a/arch/sh/Kconfig b/arch/sh/Kconfig
index 5512f446eed1..1970dde154c0 100644
--- a/arch/sh/Kconfig
+++ b/arch/sh/Kconfig
@@ -2,6 +2,7 @@
 config SUPERH
 	def_bool y
 	select ARCH_32BIT_OFF_T
+	select ARCH_BROKEN_SYS_CLONE3
 	select ARCH_HAS_CPU_CACHE_ALIASING
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG if (GUSA_RB || CPU_SH4A)
 	select ARCH_HAS_BINFMT_FLAT if !MMU
diff --git a/arch/sh/include/asm/unistd.h b/arch/sh/include/asm/unistd.h
index 3d7f35650a13..d6e126250136 100644
--- a/arch/sh/include/asm/unistd.h
+++ b/arch/sh/include/asm/unistd.h
@@ -28,6 +28,4 @@
 # define __ARCH_WANT_SYS_VFORK
 # define __ARCH_WANT_SYS_CLONE
 
-#define __ARCH_BROKEN_SYS_CLONE3
-
 #include <uapi/asm/unistd.h>
diff --git a/include/linux/runfd.h b/include/linux/runfd.h
new file mode 100644
index 000000000000..57fe336b2cb8
--- /dev/null
+++ b/include/linux/runfd.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _LINUX_RUNFD_H
+#define _LINUX_RUNFD_H
+
+#include <linux/types.h>
+
+struct file;
+struct nsproxy;
+struct pid;
+
+#ifdef CONFIG_RUNFD
+bool runfd_is_file(struct file *file);
+#else
+static inline bool runfd_is_file(struct file *file)
+{
+	return false;
+}
+#endif /* CONFIG_RUNFD */
+
+#endif /* _LINUX_RUNFD_H */
diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
new file mode 100644
index 000000000000..b453569f4cba
--- /dev/null
+++ b/include/uapi/linux/runfd.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _UAPI_LINUX_RUNFD_H
+#define _UAPI_LINUX_RUNFD_H
+
+/**
+ * enum runfd_flags - Flags for runfd()
+ * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final run file release.
+ *
+ * Always create user, mount and PID namespaces. Pass %CLONE_NEWCGROUP,
+ * %CLONE_NEWIPC, %CLONE_NEWNET, %CLONE_NEWTIME or %CLONE_NEWUTS to create
+ * the corresponding optional namespace instead of inheriting the caller's.
+ * The returned control file descriptor has %O_CLOEXEC set.
+ */
+enum runfd_flags {
+	RUNFD_AUTOKILL	= 0x00000001,
+};
+
+#endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..6245d1bb8631 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1281,6 +1281,17 @@ config NET_NS
 	  Allow user space to create what appear to be multiple instances
 	  of the network stack.
 
+config RUNFD
+	bool "Container run descriptors"
+	depends on USER_NS && PID_NS && UTS_NS && IPC_NS && NET_NS && CGROUPS
+	depends on !ARCH_BROKEN_SYS_CLONE3
+	help
+	  Allow user space to open and manage isolated runs and their init
+	  process lifecycle through an anonymous-inode control file descriptor
+	  via runfd(), poll(), pidfd_send_signal(), RUNFD_GET_EXIT_STATUS,
+	  RUNFD_GET_NSFD, RUNFD_SHARE_NSFD, FSCONFIG_SET_RUNFD, and clone3()
+	  with CLONE_INTO_RUNFD.
+
 endif # NAMESPACES
 
 config CHECKPOINT_RESTORE
diff --git a/kernel/Makefile b/kernel/Makefile
index 4ff92e24680c..eb39bd150903 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -152,6 +152,8 @@ KCOV_INSTRUMENT_kstack_erase.o := n
 
 obj-$(CONFIG_SCF_TORTURE_TEST) += scftorture.o
 
+obj-$(CONFIG_RUNFD) += runfd.o
+
 $(obj)/configs.o: $(obj)/config_data.gz
 
 # .config is small, so it is compressed with gzip rather than the image compressor.
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f2611..487408d6db36 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -3087,7 +3087,7 @@ SYSCALL_DEFINE2(clone3, struct clone_args __user *, uargs, size_t, size)
 	struct kernel_clone_args kargs;
 	pid_t set_tid[MAX_PID_NS_LEVEL];
 
-#ifdef __ARCH_BROKEN_SYS_CLONE3
+#ifdef CONFIG_ARCH_BROKEN_SYS_CLONE3
 #warning clone3() entry point is missing, please fix
 	return -ENOSYS;
 #endif
diff --git a/kernel/runfd.c b/kernel/runfd.c
new file mode 100644
index 000000000000..30e8f0592929
--- /dev/null
+++ b/kernel/runfd.c
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+/**
+ * DOC: Overview
+ *
+ * A run is one instance of a container, from setup through init exit.
+ * ``runfd()`` creates a run and returns its control file descriptor before
+ * any process starts. Namespaces can be configured through file descriptors
+ * before ``clone3()`` starts init.
+ */
+
+#include <linux/poll.h>
+#include <linux/refcount.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
+#include <linux/file.h>
+#include <linux/fs.h>
+#include <linux/anon_inodes.h>
+#include <linux/runfd.h>
+#include <linux/sched/signal.h>
+#include <linux/sched/task.h>
+#include <linux/slab.h>
+#include <linux/syscalls.h>
+#include <linux/uaccess.h>
+#include <linux/mnt_namespace.h>
+#include <linux/nsproxy.h>
+#include <linux/ns_common.h>
+#include <linux/nsfs.h>
+#include <linux/pid.h>
+#include <linux/pid_namespace.h>
+#include <linux/time_namespace.h>
+#include <linux/user_namespace.h>
+#include <linux/idr.h>
+#include <uapi/linux/runfd.h>
+
+#define RUNFD_ALL_FLAGS	RUNFD_AUTOKILL
+
+/**
+ * enum runfd_state - run lifecycle states
+ * @RUNFD_NEW:	Build phase after ``runfd()`` before any
+ *			process has entered. ``RUNFD_SHARE_NSFD`` is
+ *			permitted, and ``"/"`` must be mounted in the mount
+ *			namespace before entry.
+ * @RUNFD_STARTING:	Bootstrap phase while the first
+ *			``clone3(CLONE_INTO_RUNFD)`` call creates PID 1.
+ *			Concurrent callers wait killably; reverts to
+ *			%RUNFD_NEW if ``copy_process()`` fails, or advances
+ *			to %RUNFD_RUNNING once PID 1 is attached.
+ * @RUNFD_RUNNING:	Live phase while PID 1 is attached. Subsequent
+ *			``clone3(CLONE_INTO_RUNFD)`` calls join the PID
+ *			namespace until teardown begins,
+ *			``RUNFD_GET_NSFD(CLONE_NEWPID)`` and
+ *			``pidfd_send_signal()`` are enabled, and
+ *			``RUNFD_SHARE_NSFD`` returns ``-EBUSY``.
+ * @RUNFD_DEAD:	Terminal phase entered after PID 1 exits and the PID
+ *			namespace has killed and reaped all member processes.
+ *			``poll()`` reports ``POLLHUP``.
+ *
+ * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING and
+ * %RUNFD_RUNNING to %RUNFD_DEAD, reverting from %RUNFD_STARTING to
+ * %RUNFD_NEW only if the initial bootstrap fork fails.
+ */
+enum runfd_state {
+	RUNFD_NEW	= 0,
+	RUNFD_STARTING	= 1,
+	RUNFD_RUNNING	= 2,
+	RUNFD_DEAD	= 3,
+};
+
+struct run {
+	refcount_t		usage;
+	int			exit_code;
+	struct user_namespace	*user_ns;
+	struct nsproxy		*ns;
+	struct pid		*init_pid;
+	spinlock_t		lock;		/* Guards run lifecycle state */
+	wait_queue_head_t	waitq;
+	unsigned int		flags;
+	enum runfd_state	state;
+};
+
+static void runfd_put(struct run *c)
+{
+	if (!c || !refcount_dec_and_test(&c->usage))
+		return;
+
+	if (c->ns)
+		put_nsproxy(c->ns);
+	if (c->init_pid)
+		put_pid(c->init_pid);
+	if (c->user_ns) {
+		ns_ref_active_put(c->user_ns);
+		put_user_ns(c->user_ns);
+	}
+	kfree(c);
+}
+
+static __poll_t runfd_poll(struct file *file, poll_table *wait)
+{
+	struct run *run = file->private_data;
+	__poll_t mask = 0;
+
+	poll_wait(file, &run->waitq, wait);
+
+	if (READ_ONCE(run->state) == RUNFD_DEAD)
+		mask |= EPOLLHUP;
+
+	return mask;
+}
+
+static int runfd_release(struct inode *inode, struct file *file)
+{
+	struct run *run = file->private_data;
+
+	if (run->flags & RUNFD_AUTOKILL) {
+		struct pid *pid = NULL;
+
+		scoped_guard(spinlock, &run->lock) {
+			if (run->state == RUNFD_RUNNING)
+				pid = get_pid(run->init_pid);
+		}
+		if (pid) {
+			kill_pid(pid, SIGKILL, true);
+			put_pid(pid);
+		}
+	}
+	runfd_put(run);
+	return 0;
+}
+
+static const struct file_operations runfd_fops = {
+	.poll		= runfd_poll,
+	.release	= runfd_release,
+};
+
+bool runfd_is_file(struct file *file)
+{
+	return file->f_op == &runfd_fops;
+}
-- 
2.47.3

