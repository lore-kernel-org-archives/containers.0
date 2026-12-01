Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094723;
	b=aDoJrZBvsceL8Ts52nywIeWCqtafjE7wIDkRRFofUaCwPyne9iUaiXA7SvB6XV/GFLrh
	 MIs/1IHgGwpnjNehRQJySdxIfapk+xreXvi1o2aPsAZIzCnMJBlvTM5RkXquGo8iQ2opT
	 Q35bm4aD+QNthMlePgoaSVAT5V2kee5drV8kQhHONSbiC4B32BeD4bpGVMEcx5jS3aqR7
	 WyrzE7VkCxyBfMA83QUtCcTymryxJ6vJ2fVpQErgq1EMd+rjVX7JjUCtXTC9GrzxGq+J/
	 6WE9RQMKYRjaDSXjpBF4QiHpbr6lEmCWpG+bT1qChW8DEBoeI9+WGAjrCl2e0tXe1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6XRJ1vugxTogoOCEaPxpMco0K73jF/RSrYIybxZ4700=;
	b=pIC9QlYLNALo7B70sRJExhwC1We1lTqQIO6SWuafBzZgYl21vM75Qi3bz6Cf/SLtWJGY
	 hpX7JKNQo+9/UayUkse6qwL0tivMJjtN7ev4TqW33McQusH9XjPFcLAR63riGnsC2kBLk
	 ghzeyS6yNPeAOeEYLFrSutWg4dhHletrROE/FDVosr21KI49/Z6r+aGRWIIb8tnwFHzf7
	 0Pq8VloUEnm4S0VR5/qSj5FsWr/gvp26reipd4w4pSu3cYVi6goRF6iAGpDAnQp6zEoj+
	 P5Mk6naixsPFuYTbT7AC0b2XnOJRMcEBTjLc5Su7jU2Snu7DNw4tp/+BCf/7qzHT7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNB6h9a5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6886E606A333;
	Tue,  1 Dec 2026 03:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNB6h9a5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6F58C1F00899;
	Tue,  1 Dec 2026 03:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094722;
	bh=6XRJ1vugxTogoOCEaPxpMco0K73jF/RSrYIybxZ4700=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cNB6h9a5c8Ehym7XOts5cXYJXR6C3KR0AgS1bBt6sMcLV1E1Z5oypKJDNO0apIOM5
	 pvBVmWHwOEb1DuhKQtjTpL+kbWksYxW3wSbyVtfUClPXZn18xE2RVsubHAxiF2dr+7
	 3HSGGepjU0tSwtUAD3wi4dGpLp4Ckz6vmSCJvqfKgm5gxn3WcXEkJHQ8PO68/UFsBJ
	 19lsMe9ggvvvwvtdbLlZ6cbbw0LNaElI2m1MPwI5MqrjcZ6fLYgn0TK2S6OSqkZVNY
	 9FM8vbCz/3s/LrI42TKgI0I6ZlNfrj41q7T+3sCK181FzSqejlSjtotrqLgFGVfxbj
	 eklUzpEoc5yZg==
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
Subject: [RFC PATCH v9 22/29] ipc/mqueue: Implement ->set_nsexec() fs_context operation
Date: Tue,  1 Dec 2026 05:09:54 +0200
Message-ID: <20261201031002.593830-23-jarkko@kernel.org>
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

mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
delegated by FSCONFIG_SET_NSEXEC and leaving the context bound to the
caller's IPC namespace.

Wire up mqueue_set_nsexec() to switch ctx->ipc_ns to the target
nsexec's IPC namespace, update fc->user_ns to match, and mark mqueue
with FS_NSEXEC_MOUNT.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 ipc/mqueue.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/ipc/mqueue.c b/ipc/mqueue.c
index 322c3dd98c44..026462d9b40f 100644
--- a/ipc/mqueue.c
+++ b/ipc/mqueue.c
@@ -30,6 +30,7 @@
 #include <linux/audit.h>
 #include <linux/signal.h>
 #include <linux/mutex.h>
+#include <linux/nsexec.h>
 #include <linux/nsproxy.h>
 #include <linux/pid.h>
 #include <linux/ipc_namespace.h>
@@ -400,6 +401,20 @@ static struct inode *mqueue_get_inode(struct super_block *sb,
 	return ERR_PTR(ret);
 }
 
+static int mqueue_set_nsexec(struct fs_context *fc, struct nsexec *nsexec)
+{
+	struct mqueue_fs_context *ctx = fc->fs_private;
+	struct ipc_namespace *ipc_ns;
+
+	scoped_guard(spinlock, &nsexec->lock)
+		ipc_ns = get_ipc_ns(nsexec->ns->ipc_ns);
+	put_ipc_ns(ctx->ipc_ns);
+	ctx->ipc_ns = ipc_ns;
+	put_user_ns(fc->user_ns);
+	fc->user_ns = get_user_ns(ipc_ns->user_ns);
+	return 0;
+}
+
 static int mqueue_fill_super(struct super_block *sb, struct fs_context *fc)
 {
 	struct inode *inode;
@@ -453,9 +468,13 @@ static int mqueue_init_fs_context(struct fs_context *fc)
 	if (!ctx)
 		return -ENOMEM;
 
-	ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
-	put_user_ns(fc->user_ns);
-	fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+		ctx->ipc_ns = get_ipc_ns(fc->root->d_sb->s_fs_info);
+	} else {
+		ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
+		put_user_ns(fc->user_ns);
+		fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
+	}
 	fc->fs_private = ctx;
 	fc->ops = &mqueue_fs_context_ops;
 	return 0;
@@ -1613,6 +1632,7 @@ static const struct super_operations mqueue_super_ops = {
 
 static const struct fs_context_operations mqueue_fs_context_ops = {
 	.free		= mqueue_fs_context_free,
+	.set_nsexec	= mqueue_set_nsexec,
 	.get_tree	= mqueue_get_tree,
 };
 
@@ -1620,7 +1640,7 @@ static struct file_system_type mqueue_fs_type = {
 	.name			= "mqueue",
 	.init_fs_context	= mqueue_init_fs_context,
 	.kill_sb		= kill_anon_super,
-	.fs_flags		= FS_USERNS_MOUNT,
+	.fs_flags		= FS_USERNS_MOUNT | FS_NSEXEC_MOUNT,
 };
 
 int mq_init_ns(struct ipc_namespace *ns)
-- 
2.47.3

