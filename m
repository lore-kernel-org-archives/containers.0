Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618571;
	b=RQtwf98FRidBO9fFdR4YcTjimUIPB3z04T82Ze6guVAP4j5Yf4m780r7AAwtFfnb33R/
	 124MVoKd09cQvSmLYiyfSM5RT8bJPy6LMyGl5p0m3c5YxO3X4HRmBILsSQ8UXrBby/S7a
	 qy/7f2Xf2lB18I50Qnn9SJ0mOtcuzXhfezc27yoqZApLl2V2deROSuCLIH54Yt2U8DVPq
	 mkttxZA79Z7Q3uYJJ9YNStZFdI0mVvblfBXk0Qw4XHjS31R6P0ViZDgZuY1zsYtz+LK/R
	 8Zi/uXJdwo9Dc5DeRfNHH2kGaJXzT/DZUDpig80Im3tA/3TgPlBPCp65cpxuA1/5hEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AoCJzsvJAjnRazEkkjrI0uh4dioIk4K8dcIY6PXdUEI=;
	b=Dk6ioi6m2mfPPes6JKPWCcOaZa/aEhxrZ/kTvC4E5fIse4N38sHNU4KLgj4SpOvw7GWb
	 WDrRQ7P0Lh7gh6SLW+YrBL7BNfCUPu7slvcA7cK+ncpWCQaxDNS4Wc7+srvHY0+yY0Tsb
	 NhBkq8wQTq2YY0kn73zHu9P3fe/h2NpiwlYzTVqFiVQBpJx5EVmhGe70NkXdY9BKn0ibz
	 1zboQGaDKryLC68ApKeklJxPtvKLeh9cForEZbLM3/wCuIUUxVkYWQZvrnBA9eRixWvtK
	 IyZVI2yqhT+mVh2+5fX9kWytuHtI6itTf12+0maYz6aSxOiwVK//pdJClI6riEHPl6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJo5D97A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 956AE606B581;
	Mon,  7 Dec 2026 04:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJo5D97A
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 770651F00A13;
	Mon,  7 Dec 2026 04:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618571;
	bh=AoCJzsvJAjnRazEkkjrI0uh4dioIk4K8dcIY6PXdUEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJo5D97AbqR5WgfTJNO7jch3uHxJBNINBSEwofhCc9Er9xngz0T802XwdK+o3Yczf
	 GPOD6Gd5Vb6+5O97Eabbz3PXef17v9KySUrgMHGBtTJJ4INYVyiajALAY6kzkxPVJT
	 kmSg72Tg5DhUimBcPf6+7FDe+BJVH4C9Dx7Ut3qf3lNQV+8L/ITExmzseWZ+4vTVb5
	 lNA1FBA5wQUw6n5KhjnkDZ7Np86boGA6tmxRl9ejbA9aoQEIVBPm1rcw85PAnCr0U4
	 wedEhpJTkCDMb/6J+GqdjshAArZpnDHisGQU10OqOyAiUltv0BxW7HpYRbO7QFlcsf
	 3sYBTI1O+xPYA==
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
Subject: [RFC PATCH v11 29/29] MAINTAINERS: Add entry for RUNFD
Date: Mon,  7 Dec 2026 06:40:42 +0200
Message-ID: <20261207044042.3902629-30-jarkko@kernel.org>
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

Record maintainership and mailing list routing for runs across
their uAPI headers, core implementation, and documentation.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..da7b6a89be20 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24597,6 +24597,16 @@ L:	linux-rdma@vger.kernel.org
 S:	Maintained
 F:	drivers/infiniband/ulp/rtrs/
 
+RUNFD (CONTAINER RUN DESCRIPTORS)
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/runfd.rst
+F:	include/linux/runfd.h
+F:	include/uapi/linux/runfd.h
+F:	kernel/runfd.c
+
 RUNTIME VERIFICATION (RV)
 M:	Steven Rostedt <rostedt@goodmis.org>
 M:	Gabriele Monaco <gmonaco@redhat.com>
-- 
2.47.3

