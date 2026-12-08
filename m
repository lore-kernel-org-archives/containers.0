Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741185;
	b=vUdKtADcD7c8X6N7Tl5gTe2KLx/dqsRwZvX3OHAqVkb4/sM16QSbKrc2kYrFQNaskoBj
	 wAfnrvtPqmswS2fHCRhoR6ZQFhCd2r3/9zSYxg6lHPdeUgr7sln8J2P3IYb7BkKRFDvBY
	 5EsWWq9baEIYf10932sYNTKkMzcU6nUu7NtwjuiF/LFrgReU6N4GJqW30/sUCYZzPK/yB
	 BVkEdEP7/hbE+qyk6g5Z3ztJwevlfgPyFA7ubbfQR6MakwD7ka0K9sJzorDeXVwRlKGE/
	 c+86R8Xcl2x0i+p3YbkFjaDjBAwwuFuzzM0K82o8+D5H7szbfefgoZfT67zTYCqVQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cTKt/M/6N7QkoExkUwjP6COdVB8QmeHa+ubBMPRWris=;
	b=ndKF4PF8Ye4rWz7d9flZekLe4vdaSN2eodxjuglyGau5X2jt8Ka0AVXcXIzz1B7zOOZI
	 flz5qo+t9x0iyl3moINh9sSZ8lQcp1tQQ2AWkIP4FVF4EfgBqdq8m5FXfJNvCeQTJGg3c
	 KPvOcPQhPVkMPVF7vxcdWHluQY3AuAXy+Ygy2FVdNuZea8uFuswx56f7fsAMWtK0Am4p2
	 Af8wZY9taMcNLrGYE3nS6kTUdRFr4HAGA1n52gqGrDBwN7I7VNagN5mE5J2uI5Iqgmp0i
	 WtkcZzPW05bFja3q8YlziwVItYsCwGpBcgEomrvQoqRtljvp+i4V9kFLGInxkZ3M5cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8DZCWBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EBAF7606A689;
	Tue,  8 Dec 2026 14:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8DZCWBi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EF0BB1F00A1B;
	Tue,  8 Dec 2026 14:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741184;
	bh=cTKt/M/6N7QkoExkUwjP6COdVB8QmeHa+ubBMPRWris=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D8DZCWBickgMBOqMmgB4fJ3XAMwX4j+Aqa1W1ulMRrFiNZS560bFkKmMdRxXtPlln
	 clc1gtbJiK1VGXS9hcfkCOau4bnv0ZEgaSCelF6TcO4ojuWQrV/AphSG62wC7EGguf
	 PWOohP2HrJ0iEydYEfCKMfGEqQnPh7fwNUC53ifQ/CEPwCpq9o9UgeF+EgtvbfPa54
	 OdW77iwV8GKE3xawD5znbDyyHiXKjWeIB/z7DxVRmdXFnaTyNjlhqtGaUOrxM6ey9H
	 aiE8hmyvAayaR31UwVnz9ttVxTUc3J33nnoUcYBEBRokOBlDqTjsJ3bY5nPCbxloib
	 PAXLrXP8GwBTg==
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
Subject: [RFC PATCH v12 19/30] runfd: Add RUNFD_GET_EXIT_STATUS ioctl
Date: Tue,  8 Dec 2026 16:44:49 +0200
Message-ID: <20261208144501.1176622-20-jarkko@kernel.org>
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

Wait syscalls reap a child or report its status to an eligible parent.
A manager holding a run file descriptor may not be init's parent, and
multiple managers may need to observe the same exit status.

Add a nonblocking ioctl returning init's waitpid()-encoded status after
PID namespace teardown completes. Use poll() for notification and leave
reaping to init's parent.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/uapi/linux/runfd.h | 14 ++++++++++++++
 kernel/runfd.c             | 37 +++++++++++++++++++++++++++++++++++--
 2 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index 7e8673427ce0..dc948fe8715e 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -8,6 +8,7 @@
 #define _UAPI_LINUX_RUNFD_H
 
 #include <linux/ioctl.h>
+#include <linux/types.h>
 
 /**
  * enum runfd_flags - Flags for runfd()
@@ -55,4 +56,17 @@ enum runfd_flags {
  */
 #define RUNFD_SHARE_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x02)
 
+/**
+ * DOC: RUNFD_GET_EXIT_STATUS
+ *
+ * ``ioctl(run_fd, RUNFD_GET_EXIT_STATUS, &status)`` stores init's exit
+ * status in a ``__u32``, encoded as for waitpid(2). It does not reap init
+ * or consume the status. The caller must be in an ancestor active PID
+ * namespace (including the run's own), otherwise it fails with ``-EXDEV``.
+ *
+ * Returns ``-EAGAIN`` until PID namespace teardown is complete. Use poll(2)
+ * to wait for ``POLLHUP`` before querying the status.
+ */
+#define RUNFD_GET_EXIT_STATUS	_IOR(RUNFD_IOCTL_MAGIC, 0x03, __u32)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index f7738ba8d79f..73de586fefe0 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -17,6 +17,7 @@
 #include <linux/refcount.h>
 #include <linux/spinlock.h>
 #include <linux/wait.h>
+#include <linux/compat.h>
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/anon_inodes.h>
@@ -63,7 +64,8 @@
  *			``RUNFD_SHARE_NSFD`` returns ``-EBUSY``.
  * @RUNFD_DEAD:	Terminal phase entered after PID 1 exits and the PID
  *			namespace has killed and reaped all member processes.
- *			``poll()`` reports ``POLLHUP``.
+ *			``poll()`` reports ``POLLHUP`` and
+ *			``RUNFD_GET_EXIT_STATUS`` reports PID 1's exit status.
  *
  * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING and
  * %RUNFD_RUNNING to %RUNFD_DEAD, reverting from %RUNFD_STARTING to
@@ -276,6 +278,23 @@ static long runfd_share_nsfd(struct run *c, unsigned long arg)
 	return 0;
 }
 
+static long runfd_get_exit_status(struct run *run, u32 __user *statusp)
+{
+	u32 status;
+
+	if (!pidns_is_ancestor(run->ns->pid_ns_for_children,
+			       task_active_pid_ns(current)))
+		return -EXDEV;
+
+	scoped_guard(spinlock, &run->lock) {
+		if (run->state != RUNFD_DEAD)
+			return -EAGAIN;
+		status = run->exit_code;
+	}
+
+	return put_user(status, statusp);
+}
+
 static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct run *run = file->private_data;
@@ -285,11 +304,23 @@ static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		return runfd_get_nsfd(run, arg);
 	case RUNFD_SHARE_NSFD:
 		return runfd_share_nsfd(run, arg);
+	case RUNFD_GET_EXIT_STATUS:
+		return runfd_get_exit_status(run, (u32 __user *)arg);
 	default:
 		return -ENOIOCTLCMD;
 	}
 }
 
+#ifdef CONFIG_COMPAT
+static long runfd_compat_ioctl(struct file *file, unsigned int cmd,
+			       unsigned long arg)
+{
+	if (cmd == RUNFD_GET_EXIT_STATUS)
+		return compat_ptr_ioctl(file, cmd, arg);
+	return runfd_ioctl(file, cmd, arg);
+}
+#endif
+
 static int runfd_release(struct inode *inode, struct file *file)
 {
 	struct run *run = file->private_data;
@@ -313,7 +344,9 @@ static int runfd_release(struct inode *inode, struct file *file)
 static const struct file_operations runfd_fops = {
 	.poll		= runfd_poll,
 	.unlocked_ioctl	= runfd_ioctl,
-	.compat_ioctl	= runfd_ioctl,
+#ifdef CONFIG_COMPAT
+	.compat_ioctl	= runfd_compat_ioctl,
+#endif
 	.release	= runfd_release,
 };
 
-- 
2.47.3

