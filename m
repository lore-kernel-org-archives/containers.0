Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618512;
	b=HK8XyhkXNT5DDD1tyh8xZXfgHWoboceaIlrtWLIETIUufHNC9P511hxDLEpMHGM/PrF4
	 XNNQzQxX0BcutdlEDdETtW+8edHaZN/G1yY9H8hiY6uzdzC6XOlALlgL5FLvnpDU8K/nB
	 BNMh1ZQ9bWhDZJXTEvTQ2n9axtwVH9Lew6UTl5ahiPEiYYCVFwljjH9t5lGSxjJKRzv9p
	 JJdTrR8QtYKQFd+qa8zu9M161UEREZfhuK+hHAuXwBc0YoGWjMdxv2Ktg4ezQ5NMO0TRu
	 J19RsQvVpJa5PjiDQ9/l+jYzQEC6Ug/ofVBhKn3bAu1yCJ11E5++N3I4wSfA3g6ohRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H3ESFkg2qW8OffeSGDYBmNs6uVGMLKS0kvsXbmhDwng=;
	b=S8Cqz6IjmoSyn8N9HHXrvbwuEe1VDAH6DWcOv4syRo/mO91kQWIwjoDsFu1xUeTPzv7S
	 mXiT3SqPpHAPedbUJNYXYvFGgzYezwELtviJdeWavQYoDOw7GFai9YosK10IBtNbDjGz1
	 5IAz0zsrIc/ct4RKqEikjm9rDDKoI8CqUT7LKrogM+Q4w9/hBNQqcJOB3l/mp9OSLFOoZ
	 NMK/uQxCIu463LpfrH546qJBW2FTN9vzhJ3ntntdgs8cR3K5kQ6CyxBedehb//+f8IZoq
	 sodolMZa0yuLjdNgzSO1zka6Nj93SfxboVDL0y6rlXSep2HoaSh+H56uhqdpepXt8Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl8b4lFm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0A05760A2624;
	Mon,  7 Dec 2026 04:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl8b4lFm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 334A71F00A12;
	Mon,  7 Dec 2026 04:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618511;
	bh=H3ESFkg2qW8OffeSGDYBmNs6uVGMLKS0kvsXbmhDwng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gl8b4lFmwSFYqFmtofQjbsfE4gyDLeXtSeBA9lQa3MrzkwORLY1FjxdpD5tpLXR9M
	 c/Cr4QPGEiVHMl7e8XAzxNgkuKC135PEAOYQpGR9OZ1kNreRGLr2tJKRYt4uXqeE3x
	 XPHcBh+GQo2O24eL7qN/in8H8E5uYWsz/+IHSBfr2bnOc7tdstUNhcT1UJ8T2u4Q6c
	 qyFw1eXdB9B0ADbEx5Qyy8ucfbWpRTY1pVK18EojEjXwmXL/8hOWzrdrlHBrK/JkTl
	 autXYmgMQstJusZiATRv8OpRxArB9oQYPT5utqQHXKoDjJV/c4kADyfwdcqw0BTGQN
	 gA7iiPAbA7lhg==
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
Subject: [RFC PATCH v11 14/29] runfd: Add core infrastructure
Date: Mon,  7 Dec 2026 06:40:27 +0200
Message-ID: <20261207044042.3902629-15-jarkko@kernel.org>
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
to the run init thread group on close when RUNFD_AUTOKILL
is set, and report EPOLLHUP from poll() once the run reaches
RUNFD_DEAD.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/runfd.h      |  25 +++++++
 include/uapi/linux/runfd.h |  22 ++++++
 init/Kconfig               |  10 +++
 kernel/Makefile            |   2 +
 kernel/runfd.c             | 146 +++++++++++++++++++++++++++++++++++++
 5 files changed, 205 insertions(+)
 create mode 100644 include/linux/runfd.h
 create mode 100644 include/uapi/linux/runfd.h
 create mode 100644 kernel/runfd.c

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
index 000000000000..f46a757b1159
--- /dev/null
+++ b/include/uapi/linux/runfd.h
@@ -0,0 +1,22 @@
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
+ * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final fd release.
+ *
+ * Every run created by runfd() allocates a full set of
+ * detached namespaces owned by a fresh user namespace and sets %O_CLOEXEC
+ * on the returned control file descriptor.
+ */
+enum runfd_flags {
+	RUNFD_AUTOKILL	= 0x00000001,
+};
+
+#endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..19aa5561c4be 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1281,6 +1281,16 @@ config NET_NS
 	  Allow user space to create what appear to be multiple instances
 	  of the network stack.
 
+config RUNFD
+	bool "Container run descriptors"
+	depends on USER_NS && PID_NS && UTS_NS && IPC_NS && NET_NS && CGROUPS
+	help
+	  Allow user space to open and manage isolated runs and their init
+	  process lifecycle through an anonymous-inode control file descriptor
+	  via runfd(), waitid(P_RUNFD), pidfd_send_signal(),
+	  RUNFD_GET_NSFD, RUNFD_SHARE_NSFD, FSCONFIG_SET_RUNFD, and
+	  clone3() with CLONE_INTO_RUNFD.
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
diff --git a/kernel/runfd.c b/kernel/runfd.c
new file mode 100644
index 000000000000..8687dc1c3652
--- /dev/null
+++ b/kernel/runfd.c
@@ -0,0 +1,146 @@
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
+#include <uapi/linux/wait.h>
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
+ *			``poll()`` reports ``EPOLLHUP`` and
+ *			``waitid(P_RUNFD, ...)`` reports PID 1's exit status
+ *			without consuming it.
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

