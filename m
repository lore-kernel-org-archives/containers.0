Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741161;
	b=2A+lPk2T5QvLTyQjl4BXL1aKGumKlO0K7Aq1kAhIYhNr+5Mw9RjxlA+XIsbI9Uv11hik
	 d8konMq6ZwgDwxacHoYICWZmZYrqqlK7zcUu1XA/c9RqSYG2LJl2qNs70war9k96ZLnad
	 4zo+6cwOhcH53yls92++1HOrT5PtaBhIdzfsvIr4/DL3tReyvJ0OHgYZtBe4WMeF7Cn47
	 VPBbIeo4eDzjEGlwyf9vVw6PJ4BjBOEFVbB7DEEpCDxBVfowQKH2psjXn0Qxvr1Sutwwg
	 9qm7Rtvk9cqUUy6jidx+i9Gok0Hk17OUUiAdkCLtxQFWDT/rkWD4BnBU6cr6RqcPsfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RdDpP/QBlZAeFABbKrhQuZ3wrsbvuziA9KJn2mXknLw=;
	b=ggKzS5CQ1tnVqbc9s0yladbqeZOy+kQ1VxcyzKWZW58l+o8XvjBwtFxJfQC1MRjISwMj
	 kFR0IoJ2i1IajrpQKvbEjuRzcxiN9hwZ1KX8hb8FFYgJ0jEfdtj3l+4Wt/3acA3G0PY/5
	 XyEs241bGnhw89CdNi+Z+v3vEfxAb1WRhx1Bx2AWHTTY9ZTMzBdzKJYQdhgm+yVM3ONKo
	 YlBVKB9yuG1zPmTyTT6sCdpei8Ul6GxQ7QXL3HAhCiU+c5pq2D19UeBHZjS4AVUhtu4Qf
	 xbPjFSQVIzpf5C0gMmZWCatlskuOIE85bSBjE+gl3zfYhWS+rsQj6nFC7mPP1rE6Cqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpCGzDgb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C9701606A33C;
	Tue,  8 Dec 2026 14:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpCGzDgb
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F094E1F00A10;
	Tue,  8 Dec 2026 14:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741161;
	bh=RdDpP/QBlZAeFABbKrhQuZ3wrsbvuziA9KJn2mXknLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kpCGzDgb72WIKSwvZzKAo1/w0CijPcaggiZSCJMnIlSUTQpEusimTo6PropvNe/vJ
	 DFfDBszKYkPQ0ktGtDDw+kUszdZYf/mYA+ktY+X4GY4riqi9w0Zub0bb64c/+GcSZj
	 6BATUg62bHy6TJq1eclaWIvNYPuqoBp3aLqCUph1oxLawrjpTJwP0fp85QgStmWXnH
	 HsXEzR8NZT8gB9CKRVG+eqaVU4ComQYPOU2q+YCkPDzqKrJ8Z3zwBl8AoeEbmA92QO
	 XEa/NSaJDCJAaWu0vgpidB+c5FdQpBVM5NG0AAO6JY0wnnUopyHogDWzsw7hcZmy+x
	 9854S0ADVdAWA==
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
Subject: [RFC PATCH v12 13/30] security: Call namespace_free hook without a security blob
Date: Tue,  8 Dec 2026 16:44:43 +0200
Message-ID: <20261208144501.1176622-14-jarkko@kernel.org>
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

security_namespace_free() returns early when ns->ns_security is NULL,
skipping the namespace_free hook whenever no LSM allocates a namespace
blob. Policies that keep namespace state outside the blob, such as BPF
LSM programs using maps, are then not told when a namespace goes away.

Call the hook unconditionally. kfree() already accepts NULL.

Fixes: f675d2e95569 ("lsm: add LSM blob and hooks for namespaces")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/security.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/security/security.c b/security/security.c
index edef3bb3b939..b7d57ca7197e 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3422,11 +3422,7 @@ int security_namespace_init(struct ns_common *ns)
  */
 void security_namespace_free(struct ns_common *ns)
 {
-	if (!ns->ns_security)
-		return;
-
 	call_void_hook(namespace_free, ns);
-
 	kfree(ns->ns_security);
 	ns->ns_security = NULL;
 }
-- 
2.47.3

