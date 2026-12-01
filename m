Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094677;
	b=O8OaJ/lRddSXQFq8yP4aLXiaj/syaJtUMVwmRDXg3U1rK8r6lS2Jomg1uQFllxkOnzJJ
	 Q8o3LUsRSvFRL0oqXY/osEGUqI88Yap1IJXk4DR7gTqIme5it5g3BMJJT6eDMSnMWLcBh
	 aj/Vl2jhYokDSJikt9ifHCaWA1Y3Y4Wc4aNiEyRgNaw3EWRNdIbcCybiKe2VusKltONtn
	 XlYsloBs13FCY/tjUBRx94IBSTjjYlpf/ykY4BOn6zJ0izBmSde/PsaYrugMdF2yeEwVG
	 ntyNR1AaoO5nmCRsvq7e81SvAMKi5hsTSCc7CAjI+Mjqzd2AiaFkZ/ispIUnY0yz6tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+RvpYWt4h8P9+ic5d+2GCo+wq5oOZUsCCSIqf91A03s=;
	b=s0hLGlaYx9TcWYy5JfncKqYXnafRYmONyzdJ0Th6l+GfoKzq4FOaeUrqpRCJI0of66AN
	 L4o5pbmYFL26cLd5GfR/ElKI9MyeUlniz6AXp5D9fGplTPUMHAmricSgeR0nuqseEf/te
	 EMa2RKI9Et6Uy1YPiWzPfhpbukNBlgr6MM5iTDG7B0D5hYzvBGvt5Uh+BFpJq6kvces2X
	 DrNxxlG6JESc/7kjwZ26ITxvPEJMLUaV4r+L3PdFHwruLJf4t957a66UnbmP6+rY2QK0X
	 INljhoqX5OGxS94CnmZXum0UcWHbkHPtvNiUqRNktp+RocrXEkIBP+MWIyJeJAFxOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2OQ6Jwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ADC03606A329;
	Tue,  1 Dec 2026 03:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2OQ6Jwq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 782361F000C1;
	Tue,  1 Dec 2026 03:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094677;
	bh=+RvpYWt4h8P9+ic5d+2GCo+wq5oOZUsCCSIqf91A03s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S2OQ6JwqkLW6g0DdhmiPED8u4NFqACHdWBLxw/r5zEK8uueQkfOEFJA8P+5QqligY
	 AlME+MPqvySUbQPH39Zv9jD+V2BPYABuJQ6eSdmL7JdUio2MpgEW3oXKsw2YUtyfR9
	 wbB6P1anPwsqLOKaP1B9SY0pbyVZo+5klwaRo0b1uRTmcjfu5n7CEhHj7cVMmqFnTs
	 5ieToGUi5qnuPhly9Iq1GprRaFDlFwC3zhr3mghNX3vs2SnvmMJgAHd5TfUh+WbJmD
	 SxbCxCUWH7E5SpZv0zD3QzlNPOOpUEaO5eJ1VbepZXPpuk4GHlWF2j7NvpUW56Kbwy
	 7V7HDHb4tpbYA==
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
Subject: [RFC PATCH v9 12/29] nsexec: Add core infrastructure
Date: Tue,  1 Dec 2026 05:09:44 +0200
Message-ID: <20261201031002.593830-13-jarkko@kernel.org>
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

Linux namespaces can be created and entered individually, but userspace
orchestrators lack a single control object that binds a full detached
namespace set and an init process lifecycle behind a pollable file
descriptor. Because this object manages process lifecycle, wait and
signal delivery, VFS mount delegation, and LSM state rather than
representing an nsfs namespace entity, model it as a distinct nsexec
abstraction.

Add struct nsexec, its lifecycle states, reference counting, uAPI
flags, and anonymous inode file operations under CONFIG_NSEXEC. Drop
active and passive namespace references on final release, send SIGKILL
to the nsexec init thread group on close when NSEXEC_AUTOKILL
is set, and report EPOLLHUP from poll() once the nsexec reaches
NSEXEC_DEAD.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsexec.h      | 83 ++++++++++++++++++++++++++++++++
 include/uapi/linux/nsexec.h | 22 +++++++++
 init/Kconfig                | 10 ++++
 kernel/Makefile             |  2 +
 kernel/nsexec.c             | 95 +++++++++++++++++++++++++++++++++++++
 5 files changed, 212 insertions(+)
 create mode 100644 include/linux/nsexec.h
 create mode 100644 include/uapi/linux/nsexec.h
 create mode 100644 kernel/nsexec.c

diff --git a/include/linux/nsexec.h b/include/linux/nsexec.h
new file mode 100644
index 000000000000..9ebab74cbed4
--- /dev/null
+++ b/include/linux/nsexec.h
@@ -0,0 +1,83 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _LINUX_NSEXEC_H
+#define _LINUX_NSEXEC_H
+
+#include <linux/refcount.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
+#include <uapi/linux/nsexec.h>
+
+#define NSEXEC_ALL_FLAGS	NSEXEC_AUTOKILL
+
+struct file;
+struct nsproxy;
+struct pid;
+struct user_namespace;
+
+/**
+ * enum nsexec_state - nsexec lifecycle states
+ * @NSEXEC_INIT:	Build phase after ``nsexec_open()`` before any
+ *			process has entered. ``NSEXEC_SHARE_NSFD`` is
+ *			permitted, ID mappings may be configured on the owning
+ *			user namespace, and ``"/"`` must be mounted in the
+ *			mount namespace before entry.
+ * @NSEXEC_FORKING:	Bootstrap phase while the first
+ *			``clone3(CLONE_INTO_NSEXEC)`` call creates PID 1.
+ *			Concurrent callers wait killably; reverts to
+ *			%NSEXEC_INIT if ``copy_process()`` fails, or advances
+ *			to %NSEXEC_RUNNING once PID 1 is attached.
+ * @NSEXEC_RUNNING:	Live phase while PID 1 is attached. Subsequent
+ *			``clone3(CLONE_INTO_NSEXEC)`` calls join the PID
+ *			namespace until teardown begins,
+ *			``NSEXEC_GET_NSFD(CLONE_NEWPID)`` and
+ *			``pidfd_send_signal()`` are enabled, and
+ *			``NSEXEC_SHARE_NSFD`` returns ``-EBUSY``.
+ * @NSEXEC_DEAD:	Terminal phase entered after PID 1 exits and the PID
+ *			namespace has killed and reaped all member processes.
+ *			``poll()`` reports ``EPOLLHUP`` and
+ *			``waitid(P_NSEXEC, ...)`` reports PID 1's exit status
+ *			without consuming it.
+ *
+ * State transitions advance from %NSEXEC_INIT through %NSEXEC_FORKING and
+ * %NSEXEC_RUNNING to %NSEXEC_DEAD, reverting from %NSEXEC_FORKING to
+ * %NSEXEC_INIT only if the initial bootstrap fork fails.
+ */
+enum nsexec_state {
+	NSEXEC_INIT	= 0,
+	NSEXEC_FORKING	= 1,
+	NSEXEC_RUNNING	= 2,
+	NSEXEC_DEAD	= 3,
+};
+
+struct nsexec {
+	refcount_t		usage;
+	int			exit_code;
+	struct user_namespace	*user_ns;
+	struct nsproxy		*ns;
+	struct pid		*init_pid;
+	spinlock_t		lock;		/* Guards nsexec lifecycle state */
+	wait_queue_head_t	waitq;
+	unsigned int		flags;
+	enum nsexec_state	state;
+};
+
+#ifdef CONFIG_NSEXEC
+void nsexec_put(struct nsexec *c);
+bool nsexec_is_file(struct file *file);
+#else
+static inline void nsexec_put(struct nsexec *c)
+{
+}
+
+static inline bool nsexec_is_file(struct file *file)
+{
+	return false;
+}
+#endif /* CONFIG_NSEXEC */
+
+#endif /* _LINUX_NSEXEC_H */
diff --git a/include/uapi/linux/nsexec.h b/include/uapi/linux/nsexec.h
new file mode 100644
index 000000000000..704eb206de7e
--- /dev/null
+++ b/include/uapi/linux/nsexec.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _UAPI_LINUX_NSEXEC_H
+#define _UAPI_LINUX_NSEXEC_H
+
+/**
+ * enum nsexec_flags - Flags for nsexec_open()
+ * @NSEXEC_AUTOKILL:	Send %SIGKILL to nsexec init on final fd release.
+ *
+ * Every nsexec created by nsexec_open() allocates a full set of
+ * detached namespaces owned by a fresh user namespace and sets %O_CLOEXEC
+ * on the returned control file descriptor.
+ */
+enum nsexec_flags {
+	NSEXEC_AUTOKILL	= 0x00000001,
+};
+
+#endif /* _UAPI_LINUX_NSEXEC_H */
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..9011e6ee72a2 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1281,6 +1281,16 @@ config NET_NS
 	  Allow user space to create what appear to be multiple instances
 	  of the network stack.
 
+config NSEXEC
+	bool "Namespace group support"
+	depends on USER_NS && PID_NS && UTS_NS && IPC_NS && NET_NS && CGROUPS
+	help
+	  Allow user space to open and manage isolated nsexecs and their init
+	  process lifecycle through an anonymous-inode control file descriptor
+	  via nsexec_open(), waitid(P_NSEXEC), pidfd_send_signal(),
+	  NSEXEC_GET_NSFD, NSEXEC_SHARE_NSFD, FSCONFIG_SET_NSEXEC, and
+	  clone3() with CLONE_INTO_NSEXEC.
+
 endif # NAMESPACES
 
 config CHECKPOINT_RESTORE
diff --git a/kernel/Makefile b/kernel/Makefile
index 4ff92e24680c..28a8961815b7 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -152,6 +152,8 @@ KCOV_INSTRUMENT_kstack_erase.o := n
 
 obj-$(CONFIG_SCF_TORTURE_TEST) += scftorture.o
 
+obj-$(CONFIG_NSEXEC) += nsexec.o
+
 $(obj)/configs.o: $(obj)/config_data.gz
 
 # .config is small, so it is compressed with gzip rather than the image compressor.
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
new file mode 100644
index 000000000000..299f42cd7292
--- /dev/null
+++ b/kernel/nsexec.c
@@ -0,0 +1,95 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2017-2019 Red Hat, Inc. All Rights Reserved.
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+/**
+ * DOC: Overview
+ *
+ * An nsexec is an anonymous-inode control object opened by ``nsexec_open()``
+ * that binds a detached namespace set, an initially empty mount namespace, an
+ * owning user namespace, and an init process lifecycle.
+ */
+
+#include <linux/poll.h>
+#include <linux/wait.h>
+#include <uapi/linux/wait.h>
+#include <linux/file.h>
+#include <linux/fs.h>
+#include <linux/anon_inodes.h>
+#include <linux/nsexec.h>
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
+#include <uapi/linux/nsexec.h>
+
+void nsexec_put(struct nsexec *c)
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
+static __poll_t nsexec_poll(struct file *file, poll_table *wait)
+{
+	struct nsexec *nsexec = file->private_data;
+	__poll_t mask = 0;
+
+	poll_wait(file, &nsexec->waitq, wait);
+
+	if (READ_ONCE(nsexec->state) == NSEXEC_DEAD)
+		mask |= EPOLLHUP;
+
+	return mask;
+}
+
+static int nsexec_release(struct inode *inode, struct file *file)
+{
+	struct nsexec *nsexec = file->private_data;
+
+	if (nsexec->flags & NSEXEC_AUTOKILL) {
+		struct pid *pid = NULL;
+
+		scoped_guard(spinlock, &nsexec->lock) {
+			if (nsexec->state == NSEXEC_RUNNING)
+				pid = get_pid(nsexec->init_pid);
+		}
+		if (pid) {
+			kill_pid(pid, SIGKILL, true);
+			put_pid(pid);
+		}
+	}
+	nsexec_put(nsexec);
+	return 0;
+}
+
+static const struct file_operations nsexec_fops = {
+	.poll		= nsexec_poll,
+	.release	= nsexec_release,
+};
+
+bool nsexec_is_file(struct file *file)
+{
+	return file->f_op == &nsexec_fops;
+}
-- 
2.47.3

