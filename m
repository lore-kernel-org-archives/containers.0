Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741223;
	b=VDTmA+YKJABEa1wTM0wV3LNpdyKaWjA9iE26vhg6xk/nNPgaPTFrBFnacF0cxaC4boT6
	 5mhsBtJEVyxa2Vea5nS81t4X4AG5zuD42yJ1BXxhbLp+G+l7dJg4zvtYjm0VNLV3lEH8o
	 l8VqNHfZF5u5nsqpxsSIkHBTMQgsR/CCF+0j8FCi/r0aoPEKzjO1ak8Mxs0Bscx51D1fD
	 pdRmti+ErkiAiLkCnHEw/zg3WFgY9Hp9QPFR4NT4yCbPLUaAufSyT/IzXyjLrxLGWa/wx
	 XFiCStbzXVmfNECHKxVgtvV2iv3ydHF77MP9cs2vslUJ+j/rGFCOv+3wRq1QZBGD9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bMPa9ncBddczY08hr5uVh2zZ0ydkLWlsLdM5QBSl+zk=;
	b=G0PDNIebUPoLB9Z3Ai+8/JLAYa6qcLuNrUBbPZjbd4S7pwDI0QZHuNM6k7RB6haCAkpt
	 pEALjyJq1qxd6BO2E/7k3uTUdKfyyJ5IVoax5VD6T8bwvwXMjSznIBz1iFVACpeul8lO1
	 uv57kx36Qpfw0cYPa6RAslEfcpXIOgIvEnig5W0cMwhwwQ5dDgZe7SfxTAeAmEnASBySO
	 aJ5or5pN55adMhXnnoS8Ri2IooAR1RfzRCNUgm/yBRy2yWsl3SaVG+4foqBvp5eOqWCBG
	 T8ImF/TVJzZVK9q7MUs8bmJTEd6m7fScN3SuF+od9+Yw+m/DciWkWHxvmoU9RQTEzmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4qwfKG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B6F31606A330;
	Tue,  8 Dec 2026 14:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4qwfKG7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DC0071F00A07;
	Tue,  8 Dec 2026 14:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741223;
	bh=bMPa9ncBddczY08hr5uVh2zZ0ydkLWlsLdM5QBSl+zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k4qwfKG7KxFZBdn6kPh0ePEbHG5v+8cxg7WozJsXhnc4xQKcS3HuLIICVa1YzkOTB
	 xiTuYYXgAUTVOWy8B24fWSPZ8gP8k5T3ejO33lZdFQ9hZdEh90vopF4VuH2z3IYbOb
	 JS+e6udbvzgwxo3vO5l7U5r3nXi8vtAX4rKG20A5QsvimPo568iWqG7CNpV0pDGmV8
	 KqSQi2MlQ6yWmmRX6Oa3H6mx9jLFLZGkEApCr0FDxUF1yqQcdHAIAVSzuUOrOmkGC9
	 VY2HUYeZsyRpUZfjKR/4ETzMkkOSLCtbfufkh0muGQ91qhElk1RdxTjBKt4Iu9rGyK
	 fhYLC7LSl6BUg==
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
Subject: [RFC PATCH v12 29/30] docs: Include runfd kernel-doc in the userspace API manual
Date: Tue,  8 Dec 2026 16:44:59 +0200
Message-ID: <20261208144501.1176622-30-jarkko@kernel.org>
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

Add a page that pulls in the existing runfd kernel-doc, describes how
NS_SET_IDMAP, FSCONFIG_SET_RUNFD and MOVE_MOUNT_T_MNTNS are used to set
up a run, and link it from the userspace API index.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/index.rst       |   1 +
 Documentation/userspace-api/runfd-example.c | 127 +++++++
 Documentation/userspace-api/runfd.rst       | 353 ++++++++++++++++++++
 3 files changed, 481 insertions(+)
 create mode 100644 Documentation/userspace-api/runfd-example.c
 create mode 100644 Documentation/userspace-api/runfd.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..01972f764ffc 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -17,6 +17,7 @@ System calls
    :maxdepth: 1
 
    unshare
+   runfd
    futex2
    ebpf/index
    ioctl/index
diff --git a/Documentation/userspace-api/runfd-example.c b/Documentation/userspace-api/runfd-example.c
new file mode 100644
index 000000000000..313306ea48bf
--- /dev/null
+++ b/Documentation/userspace-api/runfd-example.c
@@ -0,0 +1,127 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/mount.h>
+#include <linux/nsfs.h>
+#include <linux/runfd.h>
+#include <linux/sched.h>
+#include <poll.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/sendfile.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+static long check(long ret, const char *what)
+{
+	if (ret < 0) {
+		perror(what);
+		exit(EXIT_FAILURE);
+	}
+	return ret;
+}
+
+static void install_init(int root_fd)
+{
+	int src = check(open("/proc/self/exe", O_RDONLY | O_CLOEXEC), "open self");
+	int dst = check(openat(root_fd, "init", O_WRONLY | O_CREAT | O_EXCL |
+			     O_CLOEXEC, 0755), "create /init");
+	ssize_t n;
+
+	do {
+		n = sendfile(dst, src, NULL, 1 << 20);
+	} while (n > 0 || (n < 0 && errno == EINTR));
+	check(n, "copy /init");
+	check(close(dst), "close /init");
+	check(close(src), "close self");
+}
+
+int main(int argc, char **argv)
+{
+	struct userns_idmap_extent uid = {
+		.lower_first = geteuid(),
+		.count = 1,
+	};
+	struct userns_idmap_extent gid = {
+		.lower_first = getegid(),
+		.count = 1,
+	};
+	struct userns_idmap ids = {
+		.nr_uid_extents = 1,
+		.nr_gid_extents = 1,
+		.uid_extents = (uintptr_t)&uid,
+		.gid_extents = (uintptr_t)&gid,
+	};
+	struct clone_args args = {
+		.flags = CLONE_INTO_RUNFD,
+		.exit_signal = SIGCHLD,
+	};
+	int run_fd, user_fd, mnt_fd, fs_fd, root_fd;
+	struct pollfd pfd;
+	__u32 exit_status;
+	int status;
+	pid_t pid;
+	long ret;
+
+	if (argc == 2 && !strcmp(argv[1], "--init")) {
+		if (getpid() != 1)
+			return EXIT_FAILURE;
+		puts("Hello from PID 1");
+		return EXIT_SUCCESS;
+	}
+
+	run_fd = check(syscall(__NR_runfd, RUNFD_AUTOKILL), "runfd");
+	user_fd = check(ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWUSER), "user ns");
+	check(ioctl(user_fd, NS_SET_IDMAP, &ids), "NS_SET_IDMAP");
+	check(close(user_fd), "close user ns");
+
+	fs_fd = check(syscall(__NR_fsopen, "tmpfs", FSOPEN_CLOEXEC), "fsopen");
+	check(syscall(__NR_fsconfig, fs_fd, FSCONFIG_SET_RUNFD, NULL, NULL,
+		      run_fd), "FSCONFIG_SET_RUNFD");
+	check(syscall(__NR_fsconfig, fs_fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0),
+	      "FSCONFIG_CMD_CREATE");
+	root_fd = check(syscall(__NR_fsmount, fs_fd, FSMOUNT_CLOEXEC, 0),
+			"fsmount");
+	check(close(fs_fd), "close fs context");
+	install_init(root_fd);
+	mnt_fd = check(ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWNS), "mount ns");
+	check(syscall(__NR_move_mount, root_fd, "", mnt_fd, "/",
+		      MOVE_MOUNT_F_EMPTY_PATH | MOVE_MOUNT_T_MNTNS), "move_mount");
+	check(close(root_fd), "close root mount");
+	check(close(mnt_fd), "close mount ns");
+
+	args.runfd = run_fd;
+	pid = check(syscall(__NR_clone3, &args, sizeof(args)), "clone3");
+	if (!pid) {
+		execl("/init", "init", "--init", (char *)NULL);
+		perror("exec /init");
+		_exit(127);
+	}
+
+	pfd = (struct pollfd) { .fd = run_fd };
+	do {
+		ret = poll(&pfd, 1, -1);
+	} while (ret < 0 && errno == EINTR);
+	check(ret, "poll runfd");
+	check(ioctl(run_fd, RUNFD_GET_EXIT_STATUS, &exit_status),
+	      "RUNFD_GET_EXIT_STATUS");
+	do {
+		ret = waitpid(pid, &status, 0);
+	} while (ret < 0 && errno == EINTR);
+	check(ret, "reap init");
+	check(close(run_fd), "close runfd");
+
+	if (!WIFEXITED(status) || exit_status != (__u32)status) {
+		fputs("Unexpected init status\n", stderr);
+		return EXIT_FAILURE;
+	}
+	printf("Run exited with status %d; init reaped\n", WEXITSTATUS(status));
+	return WEXITSTATUS(status);
+}
diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/userspace-api/runfd.rst
new file mode 100644
index 000000000000..c947b6ebe091
--- /dev/null
+++ b/Documentation/userspace-api/runfd.rst
@@ -0,0 +1,353 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========
+runfd uAPI
+===========
+
+Overview
+========
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: Overview
+
+The manager sets up the run from the outside. Its own credentials, root
+directory and namespaces never change, so a multi-threaded manager can drive
+the whole setup without helper processes. The architecture must support
+clone3(2) to start processes in the run.
+
+Pass zero or ``RUNFD_AUTOKILL`` to runfd(2). Any other flag bit fails with
+``-EINVAL``. The returned descriptor is close-on-exec.
+A run has the following namespaces:
+
+=========  ============================================  ===========
+Namespace  Initial state                                 Replaceable
+=========  ============================================  ===========
+user       owned by the caller, no ID mappings           no
+mount      empty                                         no
+PID        new, no processes                             no
+UTS        new                                           yes
+IPC        new                                           yes
+network    new                                           yes
+cgroup     new                                           yes
+time       new if ``CONFIG_TIME_NS`` is enabled          yes
+=========  ============================================  ===========
+
+Replaceable namespaces can be swapped for existing ones with
+``RUNFD_SHARE_NSFD`` before the run starts. ``runfd()`` still allocates the
+fresh namespaces first, so namespace quotas and creation policy apply even
+if the manager intends to replace them.
+
+Explicit sharing is subject to the namespace use policy, even for the caller's
+own namespace. The ioctl fails with ``-EBUSY`` while ``FSCONFIG_SET_RUNFD``
+is binding a filesystem context to the run.
+
+Lifecycle
+=========
+
+A run moves through four states:
+
+==================  =====================================================
+State               Meaning
+==================  =====================================================
+``RUNFD_NEW``       Being set up. No process has entered the run.
+``RUNFD_STARTING``  The first clone3(2) is creating init.
+``RUNFD_RUNNING``   Init is running. Other processes can join.
+``RUNFD_DEAD``      Init has exited and the PID namespace has been reaped.
+==================  =====================================================
+
+A run returns from ``RUNFD_STARTING`` to ``RUNFD_NEW`` only if creating init
+fails. The operations on a run depend on its state:
+
+============================  ===========  ========  ========  ============
+Operation                     NEW          STARTING  RUNNING   DEAD
+============================  ===========  ========  ========  ============
+``RUNFD_SHARE_NSFD``          yes          -EBUSY    -EBUSY    -EBUSY
+``RUNFD_GET_NSFD``, PID       -ESRCH       -ESRCH    yes       -ESRCH
+``RUNFD_GET_NSFD``, others    yes          yes       yes       yes
+``clone3(CLONE_INTO_RUNFD)``  starts init  waits     joins     -ESRCH
+``pidfd_send_signal()``       -ESRCH       -ESRCH    yes       -ESRCH
+``RUNFD_GET_EXIT_STATUS``     -EAGAIN      -EAGAIN   -EAGAIN   exit status
+``poll()``                    none         none      none      ``POLLHUP``
+============================  ===========  ========  ========  ============
+
+Setting up a run
+================
+
+A run is set up and started in the following steps:
+
+1. Create the run with runfd(2).
+2. Optionally, replace namespaces with ``RUNFD_SHARE_NSFD``.
+3. Install ID mappings with ``NS_SET_IDMAP``.
+4. Create filesystems with ``FSCONFIG_SET_RUNFD`` and fsmount(2).
+5. Install the root mount and other mounts with ``MOVE_MOUNT_T_MNTNS``.
+6. Start init with ``clone3(CLONE_INTO_RUNFD)``.
+
+ID mappings
+-----------
+
+The user namespace of a new run has no ID mappings. Instead of writing
+``/proc/<pid>/uid_map`` and ``/proc/<pid>/gid_map`` of a helper task, the
+manager installs them on the user namespace descriptor::
+
+    run_fd = runfd(RUNFD_AUTOKILL);
+    userns_fd = ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWUSER);
+
+    struct userns_idmap_extent ext = {
+            .first = 0,
+            .lower_first = 1000,
+            .count = 1,
+    };
+    struct userns_idmap map = {
+            .nr_uid_extents = 1,
+            .nr_gid_extents = 1,
+            .uid_extents = (__u64)(uintptr_t)&ext,
+            .gid_extents = (__u64)(uintptr_t)&ext,
+    };
+
+    ioctl(userns_fd, NS_SET_IDMAP, &map);
+
+``NS_SET_IDMAP`` works as follows:
+
+- All requested UID, GID and project ID mappings are validated before any
+  changes are made. If any mapping fails, no mapping or setgroups policy
+  changes. Each type of mapping can be set only once; omitted types are
+  left unchanged. Each map is published separately; a concurrent reader
+  need not see the UID and GID maps become available at the same time.
+- Installing a GID mapping denies setgroups(2) unless the request includes
+  ``USERNS_SETGROUPS_ALLOWED`` and setgroups(2) has not already been denied.
+- The caller must be in the run's user namespace or its parent, and must have
+  ``CAP_SYS_ADMIN`` in the run's user namespace. The normal user namespace
+  mapping restrictions, including authorization of the parent IDs, apply.
+
+An unprivileged manager can therefore pass ``userns_fd`` over ``SCM_RIGHTS``
+to a privileged helper in the parent user namespace, which installs mappings
+the manager is not allowed to install itself.
+
+Filesystems
+-----------
+
+A filesystem context is bound to a run with ``FSCONFIG_SET_RUNFD``. The
+superblock is then created for the run, even though the manager has not
+entered it::
+
+    fs_fd = fsopen("tmpfs", FSOPEN_CLOEXEC);
+    fsconfig(fs_fd, FSCONFIG_SET_RUNFD, NULL, NULL, run_fd);
+    fsconfig(fs_fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0);
+    root_fd = fsmount(fs_fd, FSMOUNT_CLOEXEC, 0);
+
+A bound context uses the user and network namespaces of the run. The
+following filesystems can be bound:
+
+==========  ==========================================================
+Filesystem  Notes
+==========  ==========================================================
+tmpfs       Defaults to the run's mapped root IDs unless overridden.
+ramfs       Uses the run's root IDs if mapped.
+devpts      Cannot use host-reserved ptys. ``ptmx`` is owned by root of
+            the run, if mapped. ``uid=`` and ``gid=`` must be mapped in
+            the run.
+proc        Uses the run's PID namespace, which must be a descendant of
+            the caller's PID namespace. ``pidns=`` is rejected.
+mqueue      Uses the run's IPC namespace.
+==========  ==========================================================
+
+For proc and mqueue, the user namespace owning the PID or IPC namespace
+becomes the user namespace of the context, and the caller must also have
+``CAP_SYS_ADMIN`` in it.
+
+The caller also needs ``CAP_SYS_ADMIN`` in the user namespace owning the
+run's network namespace if the network namespace differs from the caller's.
+Access to foreign namespaces is subject to the namespace use policy.
+
+A caller with ``CAP_SYS_ADMIN`` in its own mount namespace can also bind
+filesystems that support being mounted into a user namespace from outside
+it, such as nfs.
+
+``FSCONFIG_SET_RUNFD`` is only accepted on a fresh fsopen(2) context. Pass
+``NULL`` for both key and value, and the run fd as the last argument. Once
+parameter parsing has begun, even if the filesystem rejected the parameter,
+or the context has left the creation phase, it is too late to bind it.
+A successful bind also prevents rebinding.
+
+===============  ==========================================================
+Error            Cause
+===============  ==========================================================
+``-EBADF``       Either nonnegative fd is not open.
+``-EBUSY``       The context is no longer in a phase that allows binding.
+``-EINVAL``      Invalid arguments or descriptor types, or a proc PID
+                 namespace outside the caller's PID namespace subtree.
+``-EPERM``       No ``CAP_SYS_ADMIN`` in a required user namespace, or a
+                 namespace use policy denied access.
+``-EOPNOTSUPP``  The kernel or filesystem does not support binding to a run,
+                 or the filesystem cannot be rebound to the run.
+===============  ==========================================================
+
+If validation fails before the kernel resets the context, the context is
+unchanged. If filesystem initialization or namespace selection fails after
+that reset, discard the context and start again with fsopen(2).
+
+A caller without ``CAP_SYS_ADMIN`` in its own mount namespace is restricted:
+
+- fsopen(2) succeeds only for filesystems in the table above and does not
+  load filesystem modules.
+- The context rejects every command other than ``FSCONFIG_SET_RUNFD`` with
+  ``-EPERM`` until the context is bound.
+
+fsmount(2) on a bound context works as follows:
+
+- The caller must have ``CAP_SYS_ADMIN`` in the user namespace of the
+  context.
+- ``FSMOUNT_NAMESPACE`` is not supported. With that flag, a caller lacking
+  ``CAP_SYS_ADMIN`` in its own user namespace gets ``-EPERM``. Otherwise a
+  valid run-bound context is rejected with ``-EINVAL``.
+- The detached mount is owned by the user namespace of the context and
+  records the run's mount namespace as its origin. Ordinary move_mount(2)
+  can attach it in the caller's current mount namespace, even outside the
+  run, subject to the usual mount permission checks. With
+  ``MOVE_MOUNT_T_MNTNS``, the origin must match either the destination
+  or the caller's current mount namespace. The caller must have
+  ``CAP_SYS_ADMIN`` in the user namespace owning the destination mount
+  namespace.
+
+Mounts
+------
+
+The mount namespace of a new run is empty. move_mount(2) with
+``MOVE_MOUNT_T_MNTNS`` takes the mount namespace descriptor as ``to_dfd`` and
+populates it without entering it::
+
+    mntns_fd = ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWNS);
+
+    move_mount(root_fd, "", mntns_fd, "/",
+               MOVE_MOUNT_F_EMPTY_PATH | MOVE_MOUNT_T_MNTNS);
+    move_mount(AT_FDCWD, "/usr", mntns_fd, "usr",
+               MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE);
+
+``to_pathname`` selects where the mount is attached:
+
+=================  =========================================================
+``to_pathname``    Effect
+=================  =========================================================
+``"/"``            Installs the root mount of the run. Fails with ``-EBUSY``
+                   while a mount covers the internal root, and with
+                   ``-EINVAL`` together with ``MOVE_MOUNT_BENEATH``.
+relative path      Resolved beneath the root mount of the run. Fails with
+                   ``-ENOENT`` until the root mount is installed.
+absolute path      Fails with ``-EINVAL``.
+=================  =========================================================
+
+``MOVE_MOUNT_CLONE`` selects the source:
+
+- Without it, the source must be a detached mount tree, such as one returned
+  by fsmount(2) or by open_tree(2) with ``OPEN_TREE_CLONE``.
+- With it, the source is a path in the caller's mount namespace. The tree is
+  cloned recursively into the run, without requiring ``CAP_SYS_ADMIN`` in the
+  caller's mount namespace.
+  The resolved source must not be a symbolic link, and the destination must
+  be a different mount namespace.
+
+``MOVE_MOUNT_CLONE`` is valid only together with ``MOVE_MOUNT_T_MNTNS``.
+
+Further rules:
+
+- The caller must have ``CAP_SYS_ADMIN`` in the user namespace of the run.
+  A chrooted caller also needs ``CAP_SYS_CHROOT`` in its own user namespace.
+- ``MOVE_MOUNT_T_EMPTY_PATH`` and ``MOVE_MOUNT_SET_GROUP`` are rejected with
+  ``-EINVAL``.
+- A source mount namespace owned by an ancestor or unrelated user namespace
+  is treated as foreign. The attached tree's mount flags are locked as in a
+  less privileged mount namespace. Individual locked mounts cannot be
+  unmounted inside the run. With ``MOVE_MOUNT_CLONE``, clones of shared
+  mounts in a foreign source tree become slaves of their source.
+- ``MOVE_MOUNT_T_MNTNS`` remains available after the run has started, so
+  mounts can be added to a running run.
+
+Starting and supervising a run
+==============================
+
+Once the root mount is installed, ``clone3(CLONE_INTO_RUNFD)`` starts init as
+PID 1 of the run. Before that, it fails with ``-ENOENT``. Later calls create
+additional processes in the running run.
+
+The following example uses itself as a static init program. It copies the
+executable from ``/proc/self/exe`` into a detached tmpfs, installs that mount
+as the run's root, then starts and reaps init. With procfs mounted on the host,
+build it against the headers from this kernel and run it::
+
+    make headers_install INSTALL_HDR_PATH=/tmp/runfd-uapi
+    cc -static -Wall -Wextra -I/tmp/runfd-uapi/include \
+        Documentation/userspace-api/runfd-example.c -o /tmp/runfd-example
+    /tmp/runfd-example
+
+.. literalinclude:: runfd-example.c
+   :language: c
+
+Use poll(2) to wait for ``POLLHUP``, then ``RUNFD_GET_EXIT_STATUS`` to read
+init's exit status. To reap init, its parent must still wait for the child
+separately. For any later children started from outside the run, their
+parents must reap them without waiting for poll hangup first: PID namespace
+teardown waits for them to be reaped. Use ``CLONE_AUTOREAP`` for those
+children if their individual exit status is not needed.
+
+A blocking poll(2) keeps the run file alive. Do not rely on closing the
+same file descriptor from a different thread to interrupt a poll or trigger
+``RUNFD_AUTOKILL`` while the poll is pending. To stop the run and still
+observe its exit status, signal it while retaining the run fd.
+
+The run fd supports the following operations:
+
+==============================  ============================================
+Operation                       Effect
+==============================  ============================================
+``clone3(CLONE_INTO_RUNFD)``    Starts init, or creates a process in the
+                                running run.
+``RUNFD_GET_EXIT_STATUS``       Reports the exit status of init without
+                                consuming it.
+``pidfd_send_signal()``         Attempts delivery once per thread group.
+                                Success may mean only partial delivery.
+``poll()``                      Reports ``POLLHUP`` once the run is dead.
+``close()``                     Drops a reference to the run file. With
+                                ``RUNFD_AUTOKILL``, final release kills init.
+==============================  ============================================
+
+API reference
+=============
+
+runfd()
+-------
+
+.. kernel-doc:: kernel/runfd.c
+   :identifiers: sys_runfd
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :identifiers: runfd_flags
+
+RUNFD_GET_NSFD
+--------------
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_GET_NSFD
+
+RUNFD_SHARE_NSFD
+----------------
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_SHARE_NSFD
+
+CLONE_INTO_RUNFD
+----------------
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: CLONE_INTO_RUNFD
+
+RUNFD_GET_EXIT_STATUS
+---------------------
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_GET_EXIT_STATUS
+
+pidfd_send_signal()
+-------------------
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: pidfd_send_signal
-- 
2.47.3

